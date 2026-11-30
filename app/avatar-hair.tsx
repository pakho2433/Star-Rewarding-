type Props = {
  hair: string;
  color: string;
  girl: boolean;
  layer: "back" | "front";
};
export default function AvatarHair({ hair, color, girl, layer }: Props) {
  const glow =
    "#" +
    [1, 3, 5]
      .map((i) =>
        Math.min(255, parseInt(color.slice(i, i + 2), 16) + 48)
          .toString(16)
          .padStart(2, "0"),
      )
      .join("");
  const cap = (
    <path
      d="M76 71Q68 28 119 26Q170 25 164 72Q145 62 133 47Q110 69 76 71Z"
      fill={color}
    />
  );
  const base = (
    <path d="M73 76Q66 25 119 24Q174 23 168 80L169 119H73Z" fill={color} />
  );
  if (layer === "back") {
    if (hair === "original")
      return girl ? (
        <path
          d="M71 72Q69 24 119 24Q173 22 171 79L174 139Q156 148 145 121H92Q78 151 65 133Z"
          fill={color}
        />
      ) : null;
    if (hair === "braid")
      return (
        <g>
          {base}
          {[76, 164].map((x, j) => (
            <g key={x}>
              {[0, 1, 2, 3, 4].map((i) => (
                <ellipse
                  key={i}
                  cx={x + (i % 2 === 0 ? -2 : 2) * (j ? -1 : 1)}
                  cy={100 + i * 12}
                  rx="9"
                  ry="10"
                  fill={color}
                  stroke={glow}
                  strokeWidth="1.5"
                />
              ))}
              <path d={`M${x - 7} 154h14`} stroke="#edb465" strokeWidth="5" />
              <path d={`M${x - 6} 157l6 12 6-12Z`} fill={color} />
            </g>
          ))}
        </g>
      );
    if (hair === "ponytail")
      return (
        <g>
          <path
            d="M158 57Q194 37 188 79Q174 99 186 146Q157 141 157 106Q165 84 153 70Z"
            fill={color}
          />
          <path
            d="M170 75q-8 30 5 57"
            fill="none"
            stroke={glow}
            strokeWidth="3"
          />
          {base}
          <path d="m158 61 12 8" stroke="#e89aaf" strokeWidth="7" />
        </g>
      );
    if (hair === "pigtails")
      return (
        <g>
          {[false, true].map((right) => (
            <g
              key={String(right)}
              transform={right ? "translate(240 0) scale(-1 1)" : undefined}
            >
              <path
                d="M78 73Q50 64 50 99Q58 119 45 146Q74 151 80 122L86 85Z"
                fill={color}
              />
              <path
                d="M65 92q-8 24-7 41"
                fill="none"
                stroke={glow}
                strokeWidth="3"
              />
              <path d="m65 80 17 5" stroke="#ae88d4" strokeWidth="7" />
            </g>
          ))}
          {base}
        </g>
      );
    if (hair === "wavy")
      return (
        <g>
          <path
            d="M70 65Q67 21 119 22Q174 22 171 69Q187 83 175 100Q190 117 177 133Q188 155 166 165Q144 167 145 122H94Q100 165 74 165Q50 155 64 135Q48 119 63 103Q47 87 70 65Z"
            fill={color}
          />
          <path
            d="M77 70q-16 17-4 31t-3 31 4 24m89-86q16 17 4 31t3 31-4 24"
            fill="none"
            stroke={glow}
            strokeWidth="4"
            strokeLinecap="round"
          />
        </g>
      );
    if (hair === "bob")
      return (
        <g>
          <path
            d="M67 77Q64 24 119 24Q176 23 173 79L180 127Q154 141 143 119H97Q82 140 60 127Z"
            fill={color}
          />
          <path d="m71 81-2 41m101-41 2 41" stroke={glow} strokeWidth="3" />
        </g>
      );
    if (hair === "two-buns")
      return (
        <g>
          <ellipse cx="120" cy="71" rx="48" ry="45" fill={color} />
          <circle cx="76" cy="33" r="22" fill={color} />
          <circle cx="165" cy="33" r="22" fill={color} />
          <path
            d="M64 34q-1-16 17-13m72 13q-1-16 17-13"
            stroke={glow}
            strokeWidth="3"
            fill="none"
          />
          <path d="m80 51 8 7m65 0 8-7" stroke="#e9a9c3" strokeWidth="5" />
        </g>
      );
    if (hair === "bangs-bun" || hair === "top-knot")
      return (
        <g>
          <ellipse
            cx="120"
            cy={hair === "top-knot" ? 19 : 23}
            rx={hair === "top-knot" ? 17 : 24}
            ry="19"
            fill={color}
          />
          <path
            d="M108 18q7-12 20-4"
            stroke={glow}
            strokeWidth="3"
            fill="none"
          />
          <path d="M104 37q16 6 32 0" stroke="#bc8ac5" strokeWidth="5" />
          {hair === "bangs-bun" && (
            <ellipse cx="120" cy="71" rx="48" ry="45" fill={color} />
          )}
        </g>
      );
    if (hair === "afro")
      return (
        <g fill={color}>
          {[
            [80, 35],
            [105, 25],
            [132, 24],
            [157, 34],
            [68, 58],
            [170, 60],
            [75, 83],
            [161, 84],
            [95, 52],
            [125, 49],
            [148, 55],
          ].map(([x, y], i) => (
            <circle key={i} cx={x} cy={y} r="24" />
          ))}
        </g>
      );
    if (hair === "dreadlocks")
      return (
        <g>
          {[65, 78, 91, 148, 161, 174].map((x, i) => (
            <g key={x}>
              <path
                d={`M${x} 61q${i % 2 ? 10 : -10} 34 ${i % 2 ? -2 : 2} 80`}
                fill="none"
                stroke={color}
                strokeWidth="13"
                strokeLinecap="round"
              />
              <path
                d={`M${x + 2} 69v58`}
                stroke={glow}
                strokeWidth="2"
                opacity=".6"
              />
              {i % 2 === 0 && (
                <path d={`M${x - 4} 122h10`} stroke="#e7ba6f" strokeWidth="4" />
              )}
            </g>
          ))}
          {base}
        </g>
      );
    return null;
  }
  if (hair === "shaved")
    return (
      <path
        d="M77 66Q72 30 119 29Q166 28 164 66Q146 43 120 44Q94 43 77 66Z"
        fill={color}
        opacity=".28"
      />
    );
  if (hair === "buzz")
    return (
      <g>
        <path
          d="M76 72Q70 29 119 28Q170 27 164 72L153 57Q120 46 87 57Z"
          fill={color}
        />
        {[88, 98, 108, 118, 128, 138, 148].map((x) => (
          <path
            key={x}
            d={`M${x} 42v5`}
            stroke={glow}
            strokeWidth="2"
            opacity=".7"
          />
        ))}
      </g>
    );
  if (hair === "short-spike")
    return (
      <g>
        <path
          d="M76 72 78 43 91 34 96 25 107 31 116 21 126 29 139 23 144 34 158 39 164 72 151 55 89 55Z"
          fill={color}
        />
        <path
          d="m99 45 6-8m17 7 2-10m16 13-2-8"
          stroke={glow}
          strokeWidth="3"
          strokeLinecap="round"
        />
      </g>
    );
  if (hair === "two-side-fade")
    return (
      <g>
        <path
          d="M77 59v20m86-20v20"
          stroke={color}
          strokeWidth="8"
          opacity=".35"
        />
        <path
          d="M77 57Q78 21 111 26Q140 5 159 24Q169 40 158 59Q137 42 124 42Q103 61 77 57Z"
          fill={color}
        />
        <path
          d="M88 43q30-3 56-19"
          fill="none"
          stroke={glow}
          strokeWidth="4"
          strokeLinecap="round"
        />
        <path d="m148 37 10 15" stroke="#ffdbb8" strokeWidth="2" />
      </g>
    );
  if (hair === "spiky")
    return (
      <g>
        <path
          d="M76 73 72 44 85 46 83 20 102 35 110 8 123 29 142 9 142 36 165 21 157 47 172 47 164 74 149 55 135 60 121 48 106 59 91 54Z"
          fill={color}
        />
        <path
          d="m105 44 5-11m19 10 8-13"
          stroke={glow}
          strokeWidth="4"
          strokeLinecap="round"
        />
      </g>
    );
  if (hair === "curls")
    return (
      <g fill={color}>
        {[
          [83, 50],
          [91, 35],
          [107, 30],
          [125, 29],
          [144, 32],
          [158, 44],
          [164, 60],
          [78, 65],
          [100, 48],
          [119, 46],
          [140, 49],
        ].map(([x, y], i) => (
          <g key={i}>
            <circle cx={x} cy={y} r="13" />
            <path
              d={`M${x - 4} ${y}q-1-7 7-5`}
              fill="none"
              stroke={glow}
              strokeWidth="2"
              opacity=".8"
            />
          </g>
        ))}
      </g>
    );
  if (hair === "dreadlocks")
    return (
      <g>
        {cap}
        {[82, 96, 110, 124, 138, 152].map((x, i) => (
          <g key={x}>
            <path
              d={`M${x} 39q${i % 2 ? 8 : -3} 14 ${i % 2 ? 6 : -4} ${23 + (i % 3) * 3}`}
              stroke={color}
              strokeWidth="11"
              strokeLinecap="round"
              fill="none"
            />
            <path d={`M${x} 42v12`} stroke={glow} strokeWidth="2" />
          </g>
        ))}
      </g>
    );
  if (hair === "bangs-bun")
    return (
      <g>
        <path
          d="M77 72Q67 29 119 28Q171 27 164 72L154 66 144 68 134 65 124 68 114 65 104 68 94 65 84 69Z"
          fill={color}
        />
        <path
          d="m91 46 1 14m18-18v18m21-18v18m18-14-1 14"
          stroke={glow}
          strokeWidth="2"
        />
      </g>
    );
  if (hair === "afro")
    return (
      <g>
        <path
          d="M76 66Q70 28 118 27Q171 25 164 66Q148 49 133 53Q111 46 96 56Z"
          fill={color}
        />
        {[87, 105, 125, 145, 158].map((x, i) => (
          <path
            key={x}
            d={`M${x - 3} ${40 + (i % 2) * 8}q-4-8 5-9t7 6`}
            stroke={glow}
            strokeWidth="2"
            fill="none"
            opacity=".6"
          />
        ))}
      </g>
    );
  if ((hair === "original" && !girl) || hair === "top-knot")
    return (
      <g>
        <path
          d="M77 72Q69 33 104 28Q130 14 149 32Q171 40 163 74L150 57L143 65L137 49L124 59L114 47L101 61L93 55Z"
          fill={color}
        />
        <path
          d="M88 44q19-15 43-9"
          stroke={glow}
          strokeWidth="4"
          strokeLinecap="round"
          fill="none"
          opacity=".6"
        />
      </g>
    );
  return (
    <g>
      {cap}
      <path
        d="M88 44q19-15 43-9"
        stroke={glow}
        strokeWidth="4"
        strokeLinecap="round"
        fill="none"
        opacity=".6"
      />
      {hair === "bob" ? (
        <path d="M80 65 76 111m84-46 5 46" stroke={color} strokeWidth="9" />
      ) : (
        <path d="M162 66v42q8-12 6-24" fill={color} />
      )}
    </g>
  );
}
