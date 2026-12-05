"use client";

import Image from "next/image";
import { useState } from "react";

type Props = {
  images: string[];
  title: string;
};

export default function ProductGallery({ images, title }: Props) {
  const [selected, setSelected] = useState(0);
  const current = images[selected] ?? images[0];

  if (!current) return null;

  return (
    <div>
      <Image
        src={current}
        alt={title}
        width={600}
        height={600}
        className="w-full aspect-square object-contain border"
        priority
      />
      {images.length > 1 && (
        <div className="flex gap-2 mt-2 flex-wrap">
          {images.map((img, i) => {
            const active = i === selected;
            return (
              <button
                key={`${img}-${i}`}
                type="button"
                onClick={() => setSelected(i)}
                aria-label={`画像 ${i + 1} を表示`}
                aria-pressed={active}
                className={`border-2 p-0 leading-none ${
                  active ? "border-black" : "border-gray-200 hover:border-gray-400"
                }`}
              >
                <Image
                  src={img}
                  alt=""
                  width={80}
                  height={80}
                  className="w-20 h-20 object-contain"
                />
              </button>
            );
          })}
        </div>
      )}
    </div>
  );
}
