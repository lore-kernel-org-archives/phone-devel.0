Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155823;
	b=Qo95NullbCnaJxJi1LvlZvc8zxkKumwH0x9dc2OuJXxOTY6sUeUU8P4XupycLFZzUPNC
	 wH6UYXKZ/Q5cyVToTfiVi5EEyimLEiq6I0b1RgaGxWxqiaSCV2t+mX6w/RTSyWiYazdSl
	 luXeNrYfxhVrYfGJKJEh0ZpqoOqN1Z4WxdjE94NTxI6QhB3yuRqAPSrMUaNlEMczk52gl
	 3LbCajPIjS+FcXGDMdbON0ZjhVgYcB8Nf+MUAG7v+1Ws8G+nx/b83XGpHRHj2tb8qfBmH
	 Ydmujru5AjGKAuMDfr/LWqz1/5EUeHQ98pGl74JAeg+3QLRkettXle+DaxKOZOGrXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
	b=OeqndmiJ5bKsYpcFNSvE50EMgqHZTH/+xByIyp3+IvjqVeyFB1oX7pcEqx/ssZcBcG4S
	 eZvWUVZ+stEJ7+/ibp+a+HgkG+IK20a9WLhLWixj5am003+aYls80+5ZLCf1BJajBdxms
	 dgCn87kcWyVDHIfTbapHmjnY4v6UK4JSIPHLW30e328hMqLxkO2RinmJWZwrgJY1vx6kV
	 xPn6CZjixMHXoYWsiT6IyW4XfeFtr2yp5a2i/975gpNqL1SjcQT72OwN3hKj48QjtPXlB
	 MFCm3ptqXl/X7vfbjvXIJTtFjLdKbmH5CETqHpnUMR+xw/jCbd75Dk9a3BaVCvdY/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE278606A337
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE278606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50e26763a4so1120136166b.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155821; x=1796760621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=fJkUG0keON3y6pVcj+MCKNmMy9tkosGtXqZ+vaScx1ax4oCFt4kbqrAlQgjhY6W7qp
         il3kKRwBQwtxRV/QHSynIArAr2x0Rx9clcwCJX8uCpRE4PHFx4h7VKdD9X2uTuNa/i+/
         wJPG+rxEZMkptvExM33Bv2pG+kJTYukobg+CJo8AabgJWunraLgalnTkE0XgAEISXQlc
         zbI/QSAKD0yy1L2eVxGZQDesE8sPiG4hJWg9/1ktTz3lpB0IrIAZzkk/4vZLaaIuoIu2
         8s/wBFddz/It4ntEUVfKyY7kmK2bVeVo/0kRi7UGCqtcZG8taWOO54VvpgCyqd0rpzTf
         bTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155821; x=1796760621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=OweaFgpRE5WSYRLIiCL/uFxmLPHmnIZeeRknP+ifDYcHB+Yd60RvZHlsFZh1L0Rfdl
         WaQEClpzWxDYo5wvUKIkZQrU3a3DLGWz2hY6KUImq5QfVaZi1F3nnr0ggkLNSwjak1Ub
         9wnc3w1iq7lKZlBmkCj7mNUJaVyizjiq/ynOuRyp2cMCd7oi4d+LzxV3cJQZPN8Olm/A
         Prm+voBS8rBOw8c321xAV9attWBcsU8b1dptLzOrQ+vBCwxNZendk7gZ4Y13vyNXHRmI
         KdvRSIC5ZX8h+Kcmc7o/+TFiBmjL6kreQAjeaOjf6guiMJUBs2PjqsYtqARBdPOufP1d
         B6gQ==
X-Forwarded-Encrypted: i=1; AL+hErHcNjSvKcbE2lCY8uYILBRqFid0Aeb914nCOAzJ2ZpKUBuZtpnFJ0cj/jgTYcIZLPvSUcs54Mq166r3qQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8StQaL2/zY8fJIs1M29C4iy3/Xr0Hsny24VGtM49f7N6Zj3RCo
	ePoI6nNQStbWN0jrvhvL6Mv4cwHP2EYum6NGts3aFSKi4NbT039HQGht
X-Gm-Gg: AZFdTZdDSIGiTRYaUYu2fAZY0R6nE/LxLNW4ZkR9a4ne2UrR8PZSab9MpXjkS/ZUBIz
	dqrPQRFdZ9IEy3XLyWpU2YxrJhvcWHsvNi9lMvN/PJEdpOk0TqwWp4P+7jJ89/r2zxz3f765N+J
	Men03AVLoOVuAOQFW1sHhOZkDDKiY1z6EFkwOdGxeK9UM6nl/uBb4WBeYyJxEyFzY+KCiOHYT0B
	RU0KIbs041aRkEtqXyaAfzGQII2rHxez1Cv+9BRnlgwBHDhltdyTKpz3usFZIK+k+G8aynIRNZ9
	WLSXqg3PfM+GUaX6gmaWtCKASiJjvPNUY1WECP2Hei86TOM0ntXPDNmXJdSP8/0k+UW7PZvwW33
	DOoZ4B3nPBkRStWQqmlVKZnxPA6ut29tZ6aFA5421gnX6HjQP0tftoZcarwAvPaoZGC6FcH68Ns
	6JLXpbpnTqPBcFTG1PeX0/bLjTkwaHad54IWluuWp9vi4N2rjE2mEmeW+ytE/kuZwD1WKJnQvOG
	w0r/D7l8mb6CKTtPOMifS+wZ/Td6QfWT34D6uYT9XfsTxTSPGN8+Y23rw73TV4vvDnoeirbSRbi
	ZUBGHe/IRb18iFDsAXQPxT3AVO8ap9xU5FfllfzSk6HaqOgLFb5n+DC9DYusmdgw
X-Received: by 2002:a17:906:c10f:b0:c51:b21d:72f4 with SMTP id a640c23a62f3a-c51b21d76b4mr1872097266b.36.1796155821335;
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:05 +0300
Subject: [PATCH v4 2/6] dt-bindings: serial: mediatek,uart: Add compatible
 for MT6895
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-2-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

Add a compatible string for the UART of the MediaTek MT6895 (Dimensity
8000/8100) SoC. It works with the existing driver through the
mediatek,mt6577-uart fallback.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..a3969cfdea7e 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6895-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

-- 
2.56.0

