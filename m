Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=uzFYK9Py0plPOiAP+sFr1Q5R2pO0AekvWZE44psTt/JhdIMAEuEofjsRGnyduUw0Q1q6
	 LwcV6hnnYznPUM2VVUaLBrAyZeXrc/8/f6Okc06JGjfrxAMVmvh/Pp5mZcfESBsXd1rg8
	 KIL2Wbu0eQG402YuOybP7YZFbpTNT0Pij47GKOCx68yh0Ql4RXvmeAi93RDgMVK65oini
	 pe3QONX+7f3A5R8Vf29EOfP29VDVgD33um9oTYEovAIrrK/IDscbYB/YEEqknxAYeg8pb
	 8m4xo26yuv6H4UEazKPa70JV4Fh9EwijWpxS/19RcrkkJ1ycZDMc9OMeJWdjSN73PGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
	b=cR1KSlD1nvRpeRJvMug0QCVv4MdT9VcQOV5mgKYxeJquQXQnTrFkgYX+3f106K4bLkPn
	 2VYw+8vRQ94ZpHAoXiN4i2qjckkEGMaABOSWNzH01J5Cyuz8xoEvc/7p5qQOf7LMXExgT
	 2fk2GJgPjO//ccLUSrAG+SIcJG5USV+yG7jWuDwzarpP6vEezzMBG7/v7TEq6IUdiRYXo
	 MSU8QIx6YUztuUgdsVAJSXVFsd/eybE61bvPX+J3Mkdx/a+dUlVoEBM8s6/EhdVxdQ55F
	 medeirJx6xNVBv5DpvLa+dJ6btAt3sMafayWHa4xhzbHLIb3g7Rxspv+aLDhH9V1hxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D39606A682
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D39606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c526cd606f0so129154566b.3
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949944; x=1798554744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=taa7oiwmL8SIyCyEZKQReJPnSh367pRd0BopjTy9eg+maQoNJdUV3ERHXMNP2YyAMv
         FoELBnXzSDvTbDGcTx6dojrcxX8LRQqI0+cKXye4kWiPcVvR39PCAryCBg4yJVlzRQRl
         uTRSvJVFRloaVD4LJyCtngZgR3Qj3mHvoYCXFmQXJAwvV7frlWJfFffpy0ZEuUpHPakJ
         Dnqeq7jDoW5PbKNTW0kS6jY7jBVBVSM3Q+oD+GyPxoHp2sZO1XeJU+i/vBj3F2YRGUsW
         0JJFJUj0BbDRKdOEGYtDCW0kZ9eD65Z5IUh+pCd5sYSeXb02+RZxacEjQuoihZ7eYQfh
         oYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949944; x=1798554744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=DlvtHWbTr+zzx6Wp9ge9RBl4ozgyzDNZ/6mdS/l1Yr/nXTlm0An7zKPJ5Md6bH2Bdc
         NIEEB0gQMEZo4zjXwlFAEky+2KBEA1SDl7oyeNQ5uKexgQVD2teZ89hOUlMcwXRRa5nT
         0NWG2bmtudBRewXwxW6TdCbDoeFP7h8nA2oKW6GTXnPC651WbMaI3YI0UufVbC4CwiaI
         qDYWUCSHQ/9tgsgQlYWGmjgR+Vn0+HpPEJgww5DU8uhVpSgc8AVVprG7ehdttZv3KK+s
         6dVrXeQc+fLKnWm5Uj/eauYVEkxvrhkuR1WZL2LFdl5S4XFgn4I4NZF5mvnVioAcj2XS
         a41g==
X-Forwarded-Encrypted: i=1; AL+hErEHlROgi9LHe9Y2MbkdJCOz4QTZKniaL0Krg1I7n6tEi4LSX3DIjvgeqd9Y/RzCxzcBkm8cdH2jnQlqww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHro7NeV9NY30RijHroNx/B3P7PeH2LXrrSvONUhfLI6F+UUP0u
	XhMzC5umXzxr8ujdB3ANxl+CkEJqyxdT+FstVY84fUFExC59WgKcLgH/ftXMwNJl6X4=
X-Gm-Gg: AZFdTZcjrm2uu1bxhc1QcLSsaRJhucO7EAma/+wRlpAmJpz8bTzIaJaK7QKhufKhDcK
	bHVgwgIpfjOuYVgybQCVS5yZZpeVL2sMuHduwk9DXgYVATkTR0oFVFe+DQ5ruf4+st1VMN1iRRd
	iw/Min7O2Z6fkuQxT6c33tBBxE706fOG4KX0iwHuCyvt9t01Ro95t4okzuXvHkkcjXesbqmrXAJ
	ZSuHXgFpMYbfcDcmbbku7IEnjfGuwaxG+nCHUx47THaJb31MrFwym9to4wPUHf/tAu9ImM+GT+o
	IxCRbB99DErvmKbxfl0C5o5blqeyhvnA/6t1I8V09/+6B43O1lfhlE5XW3FMfyBKBAApHSASPz8
	6IYbuyd+kv/BOoUK6sXfWp9KFWiY2wjE7jA+A2XD8dD2iRIL2VtnBtF3Yj0PEABNS+p0DcqegxZ
	TMtNpsl6Tx39EyhL5yEThhBYWKIGX2nTvnga0Lbkn8k+w0oWSMMLS6yMCAi2Uz51A1HMaFS20FK
	XxhZNc3AWCAJndVmH3Pq9lN4be76b/Nl5eaoXl546GoDFOIjWXBqsbLZ3K5LDPHvOzdlyJvSQqc
	7/AqRqoL2P/ETQe6ey/Pkaqi05+I7PBPfzfBBSF96xCt0g/wrJOhZcFathgjuaECw4Q8cnWnIEI
	rnoJkzxzE7bLtqQlNcIQvRRSAe9Ql
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr154022966b.37.1797949944121;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:17 +0100
Subject: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1039;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=31rIq73et/52UiPHyB9Y488Wmutm6BZXLlJTXRH2AfI=;
 b=ldN7Br/mJFiOUtH07YjjqL8sKJJUEg6Ad2iUmOgGkuW6ZhQrx74F0OROrJZbJTR+3oYbXmK5V
 es32g1pkYQfCPuw28xoEsJhNRWuVvU2PBm9vTNkbUM2yttTXoMxLGVW
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

