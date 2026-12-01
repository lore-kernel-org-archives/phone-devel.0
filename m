Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123403;
	b=JEF9uBAxalqzzEfHWKyVxgvPgfFabKv02v6duWPCug+GrRUWsuxBGNsfpUjI3fq6B7uS
	 HX2KnUEqHCVv+8cJZB5DvQ0tqa/jmbKjXa+XBpftgSMS/h4EL8idsvNmdLgwiuDHDZqDv
	 Zu43g5kAKlWu3/kvzTEYZAALGRKA+CZxbu+LFY0g8LAIUb/DGsej51gMfaxWP+/l8srmR
	 5DvsY9YNh5uqPacKIk9uCz+0wLHxTc/1+sbpdWTQymrJ9jTPxsB8Btrz3YMuhxdtutpwN
	 SSMnZ53cXYlYhng8BReo/CFI237SqiEwMYRHpB/UlCjC2aPIrIN+mOHfjOiOM0ZRYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
	b=NX/10X4/9+/367ccn4rjf2GYnZMVToojCHPE9Bhv7TDurnkmXcfYffTQma1XxVeb2zp2
	 uYx56yxy2I+UZh+1tuhhKEPcPyWYEP1IHQXabhP6KkRVMV3odDhJL4nQuu1uqB4ckyyJe
	 r+VMdSv1pr/WgRfc1+r5TLmjh1Lkts68QHRAUYQ2OcFkat1fTh3qNdFvSGzrQSwYVPXvu
	 BsKZH8Kd9yWUISwYSuP1tMPwhsDi5X0UDaDKpMMizcAU7A8I1nlZmgYnij1nJk3JzQ83L
	 PgCq35zGoN+jnt/6d/FI95JaICUcL2ypw4xEOJtrukAFGQ5HdCsR76+WpNU/ZQ5aIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lKrbxjK+;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C078606A33A
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 11:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C078606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lKrbxjK+
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a574bffso888573666b.3
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 03:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796123399; x=1796728199; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
        b=lKrbxjK+AdSNyE3FwsWV5JHjPIXQq6ffJ7LoruGe+2HcVDL2Zlegb4ar1RbcAZjydw
         gKRPRksdvVu056TZKlDdc3cdszMXv8mvQ1pjh29ACiJ+Dlle61dVQqGivPT/3Xee8vSo
         wC8I6iXpSjWYgaALQsk90vy9R5WYt44SreVBbA2sYWIYv3DVckkJ0TL4T+5nzlf8f1mK
         N6IWnvByxsfSkLyvizQzrf4C2Pm1ofeMGGdAVsLzTbHx8RG/cDc4tVO99pa5eeB7GG7I
         qIoP0Sl8WuHLNKElgkbcloidAeXZcWglGvK/gzgaMekG6rAZYospYumefqdU5nM4CY8W
         3rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123399; x=1796728199;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
        b=kSJuxVh7s84qeQ9cKd9lH0A6gUO/xVOoHzKvPaQqF0dbHvG8FzDaCKehaMmF4UNyey
         N7veyGCo/NFVqfZ/EeZ0bTU//KERxRx3o0Ga4vtV2FNoVZPpFZ7aWqus4/7tsjFv07lx
         lWvMJ4mQNVcAXnDFgWqT9bA3BI1yux6PVHH4r01sJuhAm+fmsnmqoU3Vfr8XYZ9NMEDz
         8o3P9ZNlh6Bk6nieIiPzHX0nlLMyFn2bHkwsEYBbe1/OVQ1Wqa61JUTb+ENoaldCoRNR
         LWESn11C15PWPH/JvfIEhFsX64CJkVbMfh+H1JULfsOmK+sggceoimaa0pOxy6uQpMmd
         AD5A==
X-Forwarded-Encrypted: i=1; AL+hErFHMvQoHjoalzUe+COsO4kJPj+i/JVQ249YDA7zc/loXM66bKO8vOY4TGJWE/7C7gJfBU/z4zBu5HFEdg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/nJbN1tQLUpL5kailRWmYBolgBIZxUG44H6K1zFJtzyte+SpYO
	7YvFVWyiVp2no3nW2ADWQPdjfIJO5gXS7/zrMgyx3UjF4lGVUsWmKSoD+VYSQ5H2Yxk=
X-Gm-Gg: AZFdTZfmNw9Y6wAzA1ZkUUZmje8q33WuLZnY7ZL8jZnpAqGSQ7aa9FORFkHC6gCIfCw
	hArhdep8kF07S9vH3vXSYzPyMT/CLVT+KSrpAXc4upeSZAnEys186NkAIOHimFEfWgIjuvgj+6t
	tJfCIAGd2Lk5dghNLZHsnw64bbtHMKtEqVOPLYgEEj+QiHYB0O1N2TRkiaHg8eJ70fB+VKxLR7o
	eLa1bddzLNg3ZU/4IpceViAIq73vvQknrj/q2UeSa8RP/Xp9j+I2waeIXlACSjACyv8Moh6kTNb
	12HaPTbPgwbst6CydoavHZajknl6odF/dQt68Qg92n3/XLgsiSOZh2OCOXzger8zW7Cr0YnQiWN
	BhHw84xkRGEpnh3eubKSiSfMrMacWKlf6Q395BgJOA962CZsyx7Qd/FZ56xdyeEYFy0X9TSVMvD
	qs2cxAYWqYB7qlsUKIvrvCpodFJ0SwdHOts6AXrsMZd/QZfPUZH8BoWmIo5K3IKA5pMSXPeojyJ
	7deLYmfvhfYypL8P1qnXybabM6TZb8R2yxzZuOq+2H+5XLV6pD/Cs/d/vTRYTMSVLHUO3RWBftB
	6rvNt7OA6c8drQVz08wMbdkA9luMUecLC/9jaNOgPTQHaeTlOiEEScXKOZGyco5OlpdmFKDhG9q
	MoNf8Wa7nVMchR6Mx7+wxqKUKmx++Uw==
X-Received: by 2002:a17:907:e8d:b0:c52:3150:1034 with SMTP id a640c23a62f3a-c5231501223mr1431766b.33.1796123399444;
        Tue, 01 Dec 2026 03:09:59 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1290254666b.3.2026.12.01.03.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:09:59 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 12:09:56 +0100
Subject: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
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
Message-Id: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA3MDLaoVxEXmfhXo7aViYpQe
 ndHXX6L92ZyFIPTrpmp4GVu01gRVw3pWcYT2I7VlELqYgqRfdh0bWCVwZ31NunVuYVgmwXrLD3
 V8l7Q2/t33R/+9me+QB/fFS3LB7E5diJ3AAAA
X-Change-ID: 20261201-sm8650-camss-clocks-5eae9bae4baf
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796123398; l=1880;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=6PC5QFS2iWVbeAHj8BVf1vCKvoxgv/329C+ZgJYb85g=;
 b=08NaXdaopSEEr5De2IGLs42L/T4w0zI9j9YZMXamYoLXN2xPkGTob4DK6HZ4P6mZvo7nQzCkc
 yeL2FgcadaTA5wBf7naPfDMFEI+N+T9q8hbBIQI+QniBKSbzd1uOuhX
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Found by manual code review. Since in the current camss driver both
clocks get the same rate set, I don't expect any changes in behavior.

Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Not tested on a device.
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 86fbb0fd6472..bb771c95c3bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
 				 <&camcc CAM_CC_CSID_CLK>,
 				 <&camcc CAM_CC_CSIPHY0_CLK>,
 				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY1_CLK>,
-				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY2_CLK>,
-				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY3_CLK>,
-				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY4_CLK>,
-				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY5_CLK>,
+				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
 				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
 				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm8650-camss-clocks-5eae9bae4baf

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

