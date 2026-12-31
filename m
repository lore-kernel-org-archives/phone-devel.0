Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704849;
	b=IvINRhnPPGy9ZGJKKt/JghmK+uTY4Loqsx5NRAQAdjF/VF3t2TBpbA0WGp0U94FHi3WT
	 6Rz1FufC9QU9tD/rI+/PL7yCL4XFv0/qVWVzQrPLFMRBY2+4YV4YSpXAS+fZQMaxrepw6
	 AJEpd8il24EmjGnPlpuC4T4jcUYSIeGyTdQD5915yR0MiLp/BaBEyuq5P2j6i62PomNMZ
	 LBdjVkvO/QNBz6z7obH8t+LUNH6ty3ra9Ii1QRBn6Db5AIvGfLIZLEbY0DmkvVYyehFTv
	 m6oah5bGvzih+U1uSypJOM6gOJG7X1ISUnXxpCM5fwX9hWEpLf3mtIdBnvi4gC9U4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
	b=PF7M7VEZQmPMf2do+vIU/LtAIz8UIUDc7gZyQJ9uaC/9BXPqb8dW/OGlMrSMiAI71YRf
	 m4UQbLDOVUWUkM+8emnSHNpFpPY8Z/+ZPye6joyCAu2PA/2LSrvM9Fkm+yuENmH1ll3Nt
	 civaaRTjbMxFV8vqEbDyp+fDPbH1liEkkLrdMBd/bgSQixpQxTTh49HGf11EAv8LmoPKr
	 S0qDc4ah7mxW0suICvScLfsrB04CB0xiF4EYMZbMexlpiskRcxJ7xnZ5w7KKL/5LuLr02
	 Un/9KxlnCp1o4n+QWQUA8I0fB3figBmZmy+3oMbeDMZPTfdPNs/SUCMGuF5jcTKLnuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7B6606A68F
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7B6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so4131653a12.0
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704847; x=1799309647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=4CWkBd86TeQUk0g0wFH5dQRyTbXF6wkfyi+FBcLPp+ET/oPFLaYw4ReF3phOoLYzA+
         tNhPRP/1f+s7A0nNx+WuYOvvBaoqfkIQnYUU9mED87J/UcQWf8I5PvTSkHgPZoEjqZhh
         nhsgdTMpPxFbU97VPQJ14jUspZXX8IJ1LbPNcTcIbNTJZtskMwube5EqoDSFDPWm+FKL
         bu0Hrdq4YVqftNsj2iBph/CNJ90BIUHuloxGL3u/9ZvctYJJfB6PDpftKLA8aeCEKbL+
         9iv2rcb0GcEJGQ5rJafxg4GHuNCNLN3EtVZiN1xzTfHxvQq9weRB4TdAIaZnSMpwtVip
         W89Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704847; x=1799309647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=f3PimTfoXEAntidYLlA1JFYrPWFmM4tiDstXvdTIV0of1I/Gpe+c+e2TgDdnoCzvbm
         VEpdgAHd+ltQiJ3izcOicjceAl272FaxMKBwvunP6KXnONtcQXomkC3Y9UIUE4T6bMyF
         9ikBfnc4HAHstnLBU0a8DFXvzMLPLkZLo49+Byg/kp4wvurffntuFK+fETYjZRC0qot6
         agDguAb95RESXD29CzM1DnMZ5frSoFcSpUt8HFbvSozaC49h/6DRFpoFUO5ClNXzb+M6
         RQVUfKccMlmTOR/YBwB5hE9p0oxlXVyhy9XM064DgqOaY10XjzZRjReKcPVLYWXi+ZQw
         owUg==
X-Forwarded-Encrypted: i=1; AL+hErHtt+uCQS4D7szVpx1bucx8eeccC7UI+R6yaz82+gNqct89b/e1xpbrEznSMyKP94AmhTTcXwLDSFU4sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmsKAJS0cUC5nicnmpdNtYotVfC1YHq5kXh0B0EiInEFM88OLJ
	6Z7i3polYmuSd9YSh0jrI308WJF0d5VG3NreqBe6RwrV/3aL3uFlNAI2dADDmTCYgHY=
X-Gm-Gg: AZFdTZeijyy9Nr8F10nC/U2mioIArKK7bGWskaqrlzzvtm/HN2j2dHIOqFQuLruy0Ob
	fFtBJI/vfOt1K/HWn2xw5me9OfeCvEKuLTSBOSJnkiBYT746kSCVXuAWg1l4qbg0NZvQZIIMu84
	OqAls7K/SzhxcribthtIpTCkg/wFPLGx50mH0M/XI0aj5TvTcBZMT/yLV288QJccUZ6vK/nYU5t
	Ml3IjIvQg/66nSp3t1H2NWRVXCDbUMZrN4PEHjTJCsHg5zxR0OXnZBUz1LF4f+Vx+Vr26d9lHQO
	92ZkgkJ7sQqdtwMrpkOCp+f0eGTGdgoj0fGHC611j4zi4Mp07RiMs1qdS6Gel7MBLbnvqPfey99
	8z5EEcRjn9bKhxidK6/DTKeqypSLrDrcqAfR4MlUu4WCQ53t7GdgK+suUl+jgc5FTPya45ZIGx1
	zdJc1RZ/PDfMjpslnmYvisfxmj/3dq7bJmFwQOYhMuSMqDArYLMXcbEOdQVx5J1lpgvk8Xf7qMU
	2F/PIXLZKDiyNBPR73235liE4aglqf1sfaxvkhPW8y0s6LN56N17DJ5fdJLE8s4Knmwhb8dI81/
	Sw0cd/rdrrQZmCrHhZVdyFH5CYpHQcvI/OzYrn4uPxYYtV32TZzn8/2NjdkkyV/MP6TtCX9vkxe
	6DfAYjdLK+8bGNbCvjjwlEp/DrNFQNEauVViw6ptW12sSWSMTIUY7VXxv7uHGQ++JkfstyEg=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6d2ffda3506mr12934778a12.39.1798704847622;
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:13:59 +0100
Subject: [PATCH v3 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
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
Message-Id: <20261231-px8618-v3-1-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=rCTHwOlMD2x7VRKTRLBmQS5jfqxBPJKUzU3nbqseqCQ=;
 b=gVl0+cQ1PY+QcwUGCfIUNai93FdqtsdHWl3O9GAJnYRavw+CLSFsUEIDq7kYOkhOb+gmphL0T
 e0voCJJY7A0CEcy1AxsoVCBCu/MmQwHBPcBUXWfWOl9g9t6yQB4T/fB
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.98.0

