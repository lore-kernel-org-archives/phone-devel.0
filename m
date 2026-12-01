Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155820;
	b=RzSc2Z/rQek6SVpEESn/jPX69hklUsT4GNOC+XIbXEF7Ffsxx622dgAX3TR4R/0aqhtQ
	 oe4auhXNQOJeUEyHFAlQI+sThPf8uCJB392VJuTe5Zm5dAHZieWdTYvFRd3DJNTYCib4q
	 KBuBim73BTry6DxbsKutzXajQlfCGcRUBYEUwNT3ALktBx++HM8rxnbpmGg17RRjHyF6I
	 RQTGVwsLaBfl9URgQnrTn/f6Agx65u5qh9UFw3jhtxoVh14xeQg8ehv7rpcs3+rEqqRmP
	 FYzUUhObOsD+iK1et/fYpeq6gVUeccviafHC1J5sUn97mxuiETMhIBiR0lSOQogbSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
	b=arMVR72sugjj0UlgOF4ZIDcmF9hi/OLK5OEIPSpRTCSlzirPUWezn8EkEX8Kvv5rbpzG
	 YIXdzTKSdug/VJ4KcNv1tDYTTPV99VK3vXa+fcJeFWXsj+Ur2m2JA/RUidXveHuzvcigI
	 63WIOmcgVJH1Mp9WRRSoLv3A5Y1dv+3iRDslA5yte2a+ujZXf6ish1cD8YOptsCHA+g2j
	 FTUo25tkvimTlhBECG2LECUjvnao/1QJte7RdxWYUl6xI+lv6/c1KiWde0h2veYbGvyKv
	 r9D13airXAAUlJILl7kCvVyRRQvk0jDyO4rAiWRqK5WNFD8XheDI7TvQU36ffg1yM8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F3C606A32E
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F3C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c506a231b88so1616860766b.3
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155819; x=1796760619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=A760bJ0EnmcGz2k6aiMQ7vdL8TQuUiK1R050/fn5apyNlfWwT8LzAyJCKYh16zY/bs
         aZ/yNEkDWRW/G1JtRx3AHpo8JK4/wIMKzXyHumEzbVJn5sKiiwJ2fu/wZ7QixGG4UjOk
         PJBegTedxtU0OyNhWWHoNs8NxG41wkDLlhQkkzgVz7b/4B9LzxSWRuSwH3K80q3zkuuf
         kPPtNXqPYmwxy9DqLIdEmSwAfO2t53SxjbNZuexOwO246iqWI7RGzLrPkXMPx9pU3sFo
         ENI1O/GCB0r8mlVr9h/pNXewFJSbYhn5oKniteQecqw1HPLXdkGEIS8ynAFpdy+JEUQw
         H34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155819; x=1796760619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=im9Vc37irUCkAn4AGdqDVlgnMftKIqo1AGhwBXWrIcheSuwr4ILhzkT8LvfCgRaonu
         2QV+lZ5ltttZZunx6ZV53gNhb4GE3Kr0YTgJ4nBCmmoleD7jZiTby41iCxPwrkep5GVz
         B6DNoazXs6YNNvK1bs2pqv9Euns6wR4AgJrGfmaVnTpSjfORkFqV87Nr75lG+MGWPDue
         Ij9Q9PruPQdSZ4YTSEo/7Dox9pNcbVO7nztNpqujolubdw6O1O8728Z8rm2raULe0tw+
         9LKyrBDzNK16CY/69l4bvhk4Q6j+21fNBlcF15kxWa6zjFnZ+5vtYUudrhZOS0mbYSpG
         CtVw==
X-Forwarded-Encrypted: i=1; AL+hErFQfxKA8zxRovUw2Y1GQLoTqV8ahwKkHRyx3RZMs75wcpzrKdNSSVs384uRnPj9iEK1XI20OhSOaJ+a2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/mo4GXs8H5CnFt/+lMYTuFthwRp5faCJhM+vlmYRxMTtAYi1J2
	dDb76PrQW+to+GQilIPrBOI8zBzwQohEK2+WWlKdPeuHBy5SyffU7e2XHZYOSc3ALR0BM5Z7
X-Gm-Gg: AZFdTZe5p5yiaufcZcDfMQJJ5ed6MOgu1b47Y6URferlq0C/u7tHuG4OET3xeXE4b8+
	QyavdBVoFEmXZx+5zs7wZ0HborYdUBzYhL4ongLjXTie7UuXg9MQaECuSNlsdFMYMcs1VuIheV0
	7l/4bp5VuM2RUdK5jiJ40dMun62PHl9mO0Yfzz5SN7MZ1P+0y9ibp2VA+rVSg86VZErvdbLxFCx
	aCHcyu8gcbHRqCdJp8UbaOF0obyU40rSTtUurQn2VFsUXGLiDmH086WkHO5MWLGp63Oae1/7XuN
	kU6hgNcNulJX5jSqFGet9h0pG3XgQYLNSIR71QZtBFpGkOjEIeOoSdvNIJIQdbYoVRiizQdhfgK
	C4Og/qOEr4YLRYuU7A+bqdlspUdHbPwd3cncQYFEAyau8i3nt7ldCUrOFpI+MRI+Wszy4u0tYcb
	k5EUiezequLNztAgKbUp+IAAG6YmZC0zUSL/VBRKLCgi6GX/ftR2Bax+/wwbGUENXm7iQdeesdm
	sqcuTSgZaK7+KE7HtD1FYr3wglbgAoX3x+WztlreK/iHfJR7utZw4Q7hYxlMZ3kJ3gjOgQF6mmp
	7NwJCsHMEQmA4t4IYfZILAjxJ7curpYkryQpl6VjU/2FcV9yLMJD2G5iJwjDGPCwgA==
X-Received: by 2002:a17:906:6412:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c513aabb094mr2216652666b.42.1796155818722;
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:04 +0300
Subject: [PATCH v4 1/6] dt-bindings: arm: mediatek: Add MT6895 and Xiaomi
 Poco X4 GT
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
Message-Id: <20261201-initial-mt6895-v4-1-a7079f1d94db@gmail.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add the compatible for the MediaTek MT6895 (Dimensity 8000/8100) SoC,
along with the Xiaomi xaga board based on it, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..13e5c31cecba 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - xiaomi,xaga
+          - const: mediatek,mt6895
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.0

