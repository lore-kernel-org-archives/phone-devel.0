Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155825;
	b=KEsGj/WGQzxj24jLs1SPOpHW3mKle/2fiGr82dJAD/zcG8AqY+SEjvVU5bIvbrUIysHC
	 ziSSVYMRFXh0K2XgbC3Q4k2y0d5oMif7Ws8931r9cio952nssKS4EmhY8LKvdDnje0MZd
	 U2UFBosUPPzUQGx4p4cHGcczc3AHK4EKD8SYNZj796th+daChFyVgYlhFMdduc0juExvH
	 9v/fCDacIv/Gzh5R9WRn6BHOipxuh8yZNmkHHMGMiorVvPNeAn3dZaqXAz5fb8YGDBNfZ
	 QkeRu9mM/JbSQjc4JQ/LwNcr9WYyzsT4b63v37kCJ1GwK926Icy9eqjurhboL5JWxfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
	b=mxOntdmpganfkuqUv8+Db9Y3e6w/o08PHcFV3aWuhL2v/gfsUMjws9QYYOELcTFxjPAu
	 P7BF4WYd11dLeEcPInDl3wzLcFFhK9om5uxKy6bYoF6J0GA5WzV320pAIsY0RsGw60KG6
	 buEWmMydisXytlR/GwhPCllJlqmDQMWrQ555h3pss78cz3PXnJFlEvGQisHxED69B3zPw
	 fuGYMR6BP8agSB1HKolrbOi+ftVor93v6ERcs7u4gRGBqkNbcThmGdA1tN1A+rz5siQsf
	 KyTt/3Vm1MRrzwfhW0uqTey0o8uTt5KFp5uETmazmPY6jDQ92E3BuGANKYNnFuJ901Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB4E606A33A
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB4E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a1623d0so1565371466b.2
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155823; x=1796760623; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=U42KpPsXB/XwhZKNw92wX4X0MSYZNA2lVwmnAuXoLXqEmRXC11MNXrdxSmpCTakcvi
         qw2zpLqA6RrDkEUyvnkFYW6KpMFi+jpr2ixYD5B+xfCmFevIoWi7uOupOyUL5TzPeSaY
         Npc5x2a9qprVmCMyRugaDBykb7UMG5WhfZG6HiVg7qDjwoafnkVSFPZ0/4+Zfa3beRf9
         +swbZTdSR2KqZ4XLyHbzXct1NKPLzWUJZDtEjZZ6IgJVJTfkWKMFAKbOctlg6ZPQWAxs
         5IwQt5m38xtIQ1PPW1Qiip585etZ2vlnEl4ohcklSG1IfKNtNJCMR3saT+fB5Tm9yKHB
         eD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155823; x=1796760623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=sA+AnKvZOBTGxn1DhvGH1aJ2dugIBvx7prXXTRM1djvFvtRsVFN+C38UCHKVhRNDfR
         G7M+XwkMEECfXSLDhJ5aQING3CEAyQs3H5f8wgAEvpCyP4CD5AVxlSeHkqV9DypDl0pt
         AooS/pixuolRa9L4VH+tXDXuRhJgfT2YUeqDXq6PQFrR19mLrvpHGWY/iTKVSW8z3Nze
         lkuO66BK203PgNwDX5wRXIrHKeLxDx4rN2CR9ppZ3SxtJx6IrYaba6X/ONU1yQF6HqSq
         JRZUm64X0AQekzSTkYFcUzJyqEQonHUzcp1EAweawO5qrYRrA+KOccYdAWpCajdp5rLG
         5mJQ==
X-Forwarded-Encrypted: i=1; AL+hErE7IwJBYYIs/c0WoSWUm8jXPTWFSguY3oeWBbsDOP4oHe9gSEz73bly7amh3U3o+hOHTDMO3au5374e+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z88O6+HUVE4S5CJTtY3282U2Vhytwtpk+vzE2SVmRQx2Kmp839K
	dGaIFMmjn56nULIQdj/8hgj9XV2CZcQwrAk0KPdWC3Ccq/A7uFmxzzIl9qWeESf4pTVKi10c
X-Gm-Gg: AZFdTZd3DCzjUJCG2J5uCqly9yK7KY9IaSdmLi13O0f1w4XAhDTap9uQ61iH+guXIph
	cal2jdQD22J4wyzwkw4raqnpOTTfr6YjZ2pwREosQAqLN1Q2Ag7Zilcx4+g4ybHjJCPSAQGqhWy
	4C94e4K56FitcBkGIVk8p6sYZgdyCU2IEjwh94ELFhh2fc65rcQm7ug6gDAMOyfjN48ngF6q3eJ
	mip1Qy1msqYSWY4uIHSTgNeKRBLAn/oxwTvSnlLACvkttmHIjozL4tF92mnRWyBdfIX/IwizGb+
	CBVxNJ12g3caI/w0+slM7Zh/sawtWR6q+RgB0a+JKgN7/xseo1O57lZ45j+y4UB8otvTCz16pib
	ua0LxkHkg/eO1KuzOf0DikNWeKoLAywKIlwqUE53jeEf+dYjcPKkStykSTaD9F6CnbDytOpvYZK
	UBmGmzgol7FzocML2x3rKWn2R9XjTamsQWUJPdNyBQR2nj8aNrQT47UBdXMfkr/5oj8WXZsew26
	22o5OklI3Epfogs1VE3YVpbK1QAQwTSIgzJJaQ9jOI2CYKeFFtI4yvW5ZOBr57NnL7ALQynVcKC
	qEEWKkwsDbZRJyI08Pt3sD5whUkhm+rSWVN/hgGXXnrGWpeXrG/wxAZLvlNRtX1v
X-Received: by 2002:a17:906:eb56:b0:c40:36ca:9d1b with SMTP id a640c23a62f3a-c513aab5575mr2417289366b.40.1796155823390;
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:06 +0300
Subject: [PATCH v4 3/6] dt-bindings: timer: mediatek,timer: Add compatible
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
Message-Id: <20261201-initial-mt6895-v4-3-a7079f1d94db@gmail.com>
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

Add a compatible string for the system timer (SYST) of the MediaTek
MT6895 (Dimensity 8000/8100) SoC. It works with the existing driver
through the mediatek,mt6765-timer fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..ee4af54c29b5 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6895-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.0

