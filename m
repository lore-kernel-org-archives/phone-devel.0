Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140899;
	b=aoonbk6BZbKcRZxf3/j3N12WkgrgC+qZQsTvRHgKfVW6dSkdjRrkuOuPfrn/HalhgUyI
	 fVzKSE+NgP3xSvrBbWSa70Y5/HUHwmQCiadNUhTCLC4xH3OM9NnOhT00j4AC0oLMoBEca
	 EGhgVNDaTAQROCRGKeiCEUj5KjZWwBE+PCrWKaY1aP+M9gJbsea5g1XDQNEgp74SuvNMw
	 QASqp7QYEDH6jkY+s/x6yEEUawBH2h1dgfAz5y9CiJNTt9XgVbRcDZUQC3Zin25+rLz0s
	 mZceu/XRshaZRv1Hy5ObC89GR6sI397MLxGLGGG2N4GNFNcnS4ps+ALAjIZYSneHvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
	b=jWevDkoHsruv5vP04bcDfgby2pvW5MNhwneUdoZZ3MEfSJtstjTRoqGroO1bo3DbUUe9
	 vooCjREm1Rnyipkn/Qh0V2yEdeHH1WoI8SJzxnN85ChzZd4DbFvGXWaODLiKAqadgfEmB
	 TtByLyZ1J6d+DE0tRAAd4a/XF/OU5OLiehvwRstebW5e53gDJRW/7vDeuYeHnsTN4ZzRi
	 nROfu3bybY9WP+80+/jZgv8+3Mgbb9ixQakDetnl+ZHoXbf+V0crNq4yUBHcwTwKkN3D4
	 tjVDVbmth4kNPZK339QPE5x1iv0MAhO7z251iOaBEOjs28oyPajq/GLi9qE2kJkoumA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="qV/Ludj/";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE27606A68C
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 16:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE27606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=qV/Ludj/
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso16990601a12.3
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 08:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140897; x=1796745697; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=qV/Ludj/n5tKlw1LghRhXwR6XrNaDbT+y8u482pwxBWFqbQBw3P0G6O0NnHYxhtHPo
         m5puSvfcwdKpMyRrj7aJjQFHoCp95lSOYv9aI+w7kfIZWMczYqwuAXHS23H+OYQGLTpR
         HNcfBEntIIJ6KNmvXnvvgA+TOkD2qrkhOsKYhwzXu8PQhFU+cDOjgicDGOEnS9dcZ9Fb
         bYyna0/7+ZQptg9EdNGfkKtuWP5sKJtQJtnSzQ75fIpp0bjDtG5pTSADqLflDRMyQy8B
         uiKv6hJUxOHZ6R25Z0UgIOF3vTjQkcUtfdMsHkOcE2NAHCkLZ0NIdupwjZpeps1OHOEK
         dxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140897; x=1796745697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=S6EDnk5Rp5ntPIDGsTqutgFp8w/2nI6acel7vepzAT5+pWsnusj1/n+OUOhjokbUI3
         Ufx2Wu7VJfFy6x3U5nStl2DF9QXwxT0tSyE6UxmuWQGZ8LfHnZXRqzCQXnk8izZJeXzZ
         4+hfKaVBKfs0BjJams/qpusvzPuueYQ8Zg/vE/qlaTs55YB3aZW0c1HaUok99ADtHpOY
         chwPvhOp6qVsIhvntERatzn7vGe4s99yEcem2ItpCb1nl/svVO0j80yRjOF9lOGd4NuT
         ZqvimiuCh/V2AThskxgZ+O7Omq+gsWh/u3ZSip4AyRJ8OIjh/e6vzC2wn2cgfaJzSKgb
         0gtw==
X-Forwarded-Encrypted: i=1; AL+hErEMrunI5Y/VJZF3L1WECzq9orYH1eL3DnWYrsZnuYVYfI1jwV/fPx+hHPGM9yw7bKpb9uos1tPL43pvXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9FB28VRI9sqt5nPxYtIlODat6gDay6ecw300N712gpbTZiPuvw
	mKErSjbYW3vdrDFGr7hf0Vx1vyQCdPwQnjkiz3hfBXzi7w+Sa3gr0bdqkrWQ2P0UoYw=
X-Gm-Gg: AZFdTZcUMMXAduzpRoU9zLK6s7qjfpPscm0kdN0dU138rsJWdhnrbLDOVQQKFV77/kV
	vYUkCuzuOvODoRQNSzBvsF52XNZmoLdzZanm0rcfb3aKKnIfHsbAFrlBjn4YzXMmj9EBsDq+eed
	w/57P1HB9CsuSDmBGeOHfiXIwH6/Xlzz+77MCO1uEKpVtGYyg4iTDPWX3Eb43d8oSbuKcbhwuz4
	Jmsu9PaXFAR1ZoLuBi4bcUoXxRuqwIxzkmP5ueBmV7TVNlyRIGx3u6yKRZ8DGmv/rzfUwfMmW2f
	FGBtZARQA5IsALKl7R2bndYO79oPms6Tb1/pl6QCNdtJ1+JP9LMvclE1M+BbOgmyM6DZ6qbSaxB
	bj5Wxdyu5BRCazJNqqgpoQKipyRX4jxbcIHJF93/iKr/ARVXyUXRQPwY00W9ys7JxqEFeJSVzXx
	H2/GlyUpD0dgfo2inUZxrP4qLduDOHwfzbEyZdDXC2s5uSTbKsg/JG5+4poG8E0MNAa8ZCr8HPS
	zbb7hU3FnZvTlyA+2ZgkWXse5lvlmo7aT9HWopPZBQTXwkd4S9Kp1X3UMm0fy4MSJ3VHJUm2oCY
	tLzk8BPp+4r7vmADy0z1uFQbmELOn0Wmnadv7r7fBNE8NKowVK/9TfaWPZKQ7ggGkEQw
X-Received: by 2002:a05:6402:4001:b0:6b7:a357:3761 with SMTP id 4fb4d7f45d1cf-6ba37ec0a9fmr27155826a12.31.1796140896558;
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:19 +0100
Subject: [PATCH v2 2/2] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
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
Message-Id: <20261201-sm8650-camss-clocks-v2-2-aa78a823751b@fairphone.com>
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1843;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=tSbYgEYxZBWeMO6AZMBEY4sZuSvK4h3xuBWp25b21lU=;
 b=P3JwKl1c4dDPAS3CqDw5xN9706uTdlbpPR5nNL35lT0Dc2fltaO45Zmx+AQMJ9Ao+qQ54Miq7
 LAEn8j37KEgB8YI0JRCoNBm6DPaN+EjefeRe/qoGULgZnxEwVCeXM7O
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Found by manual code review. Since in the current camss driver both
clocks get the same rate set, I don't expect any changes in behavior.

Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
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

-- 
2.56.1

