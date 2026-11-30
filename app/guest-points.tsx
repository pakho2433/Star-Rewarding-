import { useRef, useState } from 'react';
import { apiFetch } from '../lib/api';
import { categories, reasons } from '../lib/catalog';
import { CheckCircle2, LoaderCircle } from 'lucide-react';
type Props={qrToken:string;lang:'zh'|'en';student:{id:string;zh:string;en:string;class:string;no:string}};
export default function GuestPoints({qrToken,lang,student}:Props){
  const t=(zh:string,en:string)=>lang==='zh'?zh:en;
  const [sign,setSign]=useState(1),[category,setCategory]=useState('academic'),[reason,setReason]=useState('participation'),[amount,setAmount]=useState('5'),[note,setNote]=useState(''),[busy,setBusy]=useState(false),[message,setMessage]=useState(''),[error,setError]=useState('');
  const requestId=useRef<string|null>(null);
  const reset=()=>{requestId.current=null;setMessage('');setError('');};
  const choose=(nextCategory:string,nextSign:number)=>{reset();setCategory(nextCategory);setSign(nextSign);setReason(reasons.find(r=>r.category===nextCategory&&r.sign===nextSign)!.id);};
  const value=Number(amount),valid=Number.isInteger(value)&&value>=1&&value<=1000;
  async function save(){
    if(!valid||busy)return;
    setBusy(true);setError('');setMessage('');requestId.current??=crypto.randomUUID();
    try{const response=await apiFetch({method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({action:'scan_points',qrToken,delta:sign*value,category,reason,note,requestId:requestId.current})});const data=await response.json() as {error?:string;ok?:boolean};
      if(!response.ok) {setError(data.error==='INVALID_QR'?t('無效的學生 QR code','Invalid student QR code'):t('未能儲存，請檢查分數及原因後重試。','Unable to save. Check the points and reason, then retry.'));return;}
      setMessage(`${sign>0?'+':'−'}${value} · ${t(student.zh,student.en)} · ${t('已儲存','Saved')}`);
      // Keep the request id until fields change, so retrying cannot award twice.
    }catch{setError(t('連線未完成；可重試，同一筆不會重複入帳。','Connection interrupted. Retry safely without double counting.'));}finally{setBusy(false);}
  }
  return <div className="guest-points">
    <p className="scan-access-note">{t('免登入掃碼記錄，只適用於此學生。紀錄會標示「QR 掃碼（免登入）」。','No-login QR entry for this student only. Recorded as “QR scan (no login)”.')}</p>
    <form onSubmit={e=>{e.preventDefault();void save();}}>
      <fieldset disabled={busy}><legend>{t('加分／減分','Add / deduct')}</legend><div className="login-tabs"><button type="button" className={sign===1?'active':''} aria-pressed={sign===1} onClick={()=>choose(category,1)}>{t('獎勵加分','Add points')}</button><button type="button" className={sign===-1?'active':''} aria-pressed={sign===-1} onClick={()=>choose(category,-1)}>{t('提醒減分','Deduct points')}</button></div>
      <label htmlFor="guest-category">{t('表現類別','Category')}</label><select id="guest-category" value={category} onChange={e=>choose(e.target.value,sign)}>{categories.map(c=><option key={c.id} value={c.id}>{t(c.zh,c.en)}</option>)}</select>
      <label htmlFor="guest-reason">{t('原因','Reason')}</label><select id="guest-reason" value={reason} onChange={e=>{reset();setReason(e.target.value);}}>{reasons.filter(r=>r.category===category&&r.sign===sign).map(r=><option key={r.id} value={r.id}>{t(r.zh,r.en)}</option>)}</select>
      <label htmlFor="guest-amount">{t('分數（1–1,000）','Points (1–1,000)')}</label><input id="guest-amount" type="number" inputMode="numeric" min="1" max="1000" step="1" value={amount} onChange={e=>{reset();setAmount(e.target.value);}}/>
      <label htmlFor="guest-note">{t('備註（選填）','Note (optional)')}</label><input id="guest-note" maxLength={200} value={note} onChange={e=>{reset();setNote(e.target.value);}}/>
      <button type="submit" className="button primary" disabled={!valid||busy||Boolean(message)}>{busy?<LoaderCircle className="spin" size={18}/>:<CheckCircle2 size={18}/>} {t('確認並儲存','Confirm and save')}</button></fieldset>
    </form>
    {error&&<p className="form-error" role="alert">{error}</p>}{message&&<p className="scan-success" role="status">{message}</p>}
  </div>;
}
