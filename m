Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471112;
	b=FM5A/TaHEJm80xBW86+Qaw6opRp8IvufVotgdNkMvxR6xIRhsWTqhIbnLtHEyaFY0iYr
	 vH1cMxJIILQS2kJxpkcuilo/QU0R7hrIi+0fQFA00EJHxPmdvOAvVul1IQtKHFY+SH9fw
	 htW9qdaFc2pZtoG7nCkLBf2C048W9oAv7fNJd5QyibtM4BeEfHNyvG0UXzn2mkSp22bY2
	 krNqrydv8yJM+RncWZgELp36sWMitKlifYWh1IhrBMuyRxbRUNnRWBitKa3jXZrK4h+47
	 HoR2Q3bqlkv3SHt3WFX26rCvVkqDb/TJljR1lVqSMcnhnDoghJeuujo6x09GVIUoxug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
	b=FuqP1DhpDWEH7dVewRAsP2F1ywO+ZhpYtrdeyx/I244awFA3aluaq2qVIh8cbaCFFj7b
	 3HnouwkEIulKyPaLhvLyYJ72/dSkiXw7mkHrahMxFy8OiLGb2poN7SwCtrwYHGOjQV5Ki
	 1ZQDhz8AsxbYTepf4C98zcfyRCZZZznqS7XYUqRjH30DIEcOmXRWa6m4x87g+mxJx/pnX
	 90j22hpw90B1KWsklpBS6xyTyCGLHwIZfC0XKe1pB/tFI82WB38GRy2w859kCws7zkDzg
	 e2B7e2or2JcgwILpW31+mxtYVkXlQLxuaHaxHfQueMlREdT0DCkVO4QgQVtslLnZTew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JjZAFm9/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D5D606A331
	for <phone-devel@vger.kernel.org>; Thu, 17 Dec 2026 01:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D5D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjZAFm9/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so1570685e9.3
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471110; x=1798075910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=JjZAFm9/+VA0qwyHMljomMo8vVAby8A+BRLuRhBlZoRwJiovYuJe9p4gP9kbZVQ3Q1
         lcWG1VjSKd3FeCKUlUgJkKV9Y+IoBwX8+v5teVhmRIV5G4quZhRIKSftP5WMIXZv0HsF
         r5lEzLMkEIpn89jcLhSQoM3WQ0KtqeuHwuLYLctRwRBzEwU5pgDrBHlJWhTFQG6xBPla
         BT8J1/1OTJB0SvJtFPCn+PvHzE+7qmjzP3JDWXY8y7KEo5LGdfMh0ER7r2AE2Jbizq2e
         3qPc3Rthdjt4Yld+dt6Bl82FVZ7zJQDJRMUpml0cnZhYdhPvUSqkjptEw69gAy4Lb1S3
         BTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471110; x=1798075910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=wb51guO0FL+znMk1LeGFzWH/+onZN9Eob78lbe3y2iwvSDOEVbxKO+3rxETVqPghf4
         YaAL0HltaA4BP1e7Povi/4CGeem8MJ/r1vxG/C4KKuMsBATKgz11jsjKBaS7+C3wfqJx
         tIolBFj8cRuJuVr1+xYoxbHIt02IEJ5ZoH/VUn6/4lhPI3jIVyDe6ukHtSoStPNuYx4z
         VwvB1E6ShMMXvey/EYEJ0biVuGWduMIFQpAe/2QROvoDUSSwIxGl3Bo6wSVXx1Vb/Mqx
         1p+zJ2tgahRpX5UX9bB+za19UtZ/+kO/9PC/5Nuo3SU9urVWzWNmGn4/QGk7e8w/hels
         /qPw==
X-Forwarded-Encrypted: i=1; AL+hErFgWHH115t/LJBgpxdJS0P/GfDAX84jwKeCbxlkq1m/BMq5iaOCtdwBcAfrdubJ5WNl8eRq/BZsrGgVGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGaK8aCY2fwj++WmZKEAIpS1tPA4Ds1SUwdlgvdfZ6MZWj7Cw1b
	FPc9f/kDyqKA7lFnasz0fYFCRG2ikiGL2orh2qtT3DHAUSq9BwaIV3B/
X-Gm-Gg: AZFdTZfzEKW0m/Jf3b5UJGtTZ2+lBrcC852GoQc1fajDeW2LhmnBKIaWV9pgFGkxd1R
	7z84+F4tZH5tTZY1YFzkYCkFEGYoctmVrcedee4C8ROoJx0teXUnAP1YDG0kkrtGkEFsr17t1zn
	kfYQFP/63UVGumYjPrRgKB/MyreXYgQiqHnJUfwO6gFTbZvrl0bxFW4pD60x4TCxeqAf4OTIJJk
	WuMNGfmvDhhYIj1yX0ejFU4v3y4UgdIQERo9C7hNmTm4er6kYlNor7W8xJVgVRuK4wGHK8cr2np
	32c463351oHkiz4uSFbmdtq0bv4wiK1qkNYCszH/H9RKPWo0PYaCQDamAqlqV9GtOv4ac7tigWP
	tnVke02IIX4b6lYZ8oc+gn1iiHmz552LdBsPlL5eRPN2N5YqJfwObTz70cHVbCIa2Vvoz7OntLI
	kn4qAoCStdInStA/11zHlegRU82B9RDU0oAOCCmjDW5MwG+PpC4Udt4Xc3TxfdK0KBUbNgksIcz
	TtL3XoI8NMCC+CQ3wt1Ok4poGAgbVEd3Rwi3Iu3mjiFh8okKvq9W0m0SdXDQttrRoO03r4EIOVp
	fssDDv5T6FZ/nP+NqepmBTIUS61L8SP+TAh/aJVQQWN9LdDKhv35a8SpE48AwoXkbKdcwa5oc7+
	V3VCrQnYa7SgU5x8K+82nmLG4+YJcTrrf+w6oclOkPh1A3aUHdP5b0j4JZebUuxPNZwiDHJ4=
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd9e0faa82mr4888875e9.35.1797471109965;
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:32 +0100
Subject: [PATCH v4 1/2] dt-bindings: phy: samsung,usb3-drd-phy: Add
 Exynos7885 support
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
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-1-ffd69bd78024@gmail.com>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

Document Exynos7885 compatible.
Exynos7885 USB PHY has two clocks (ref and phy) like Exynos850, which
are already described in bindings.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
---
Changes in v2:
 - Add Reviewed-by: tag

Changes in v3:
 - None

Changes in v4:
 - None
---
 Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
index a9af03066d8d..b258c6597700 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
@@ -33,6 +33,7 @@ properties:
       - samsung,exynos5515-usbdrd-phy
       - samsung,exynos7-usbdrd-phy
       - samsung,exynos7870-usbdrd-phy
+      - samsung,exynos7885-usbdrd-phy
       - samsung,exynos850-usbdrd-phy
       - samsung,exynos990-usbdrd-phy
       - samsung,exynosautov920-usb31drd-combo-ssphy
@@ -236,6 +237,7 @@ allOf:
               - samsung,exynos5420-usbdrd-phy
               - samsung,exynos5515-usbdrd-phy
               - samsung,exynos7870-usbdrd-phy
+              - samsung,exynos7885-usbdrd-phy
               - samsung,exynos850-usbdrd-phy
               - samsung,exynos990-usbdrd-phy
               - samsung,exynosautov920-usb31drd-combo-ssphy

-- 
2.56.1

