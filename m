Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589176;
	b=NJwobwgsNeruSFoAU6/5mA5HYXjyeVhF6zWheDvnmgOr983W9z4sBT7Rgk0UrEk73CoY
	 mi51Mid+Bu3IEhF4oYL1kLcCjzu87At57I2W6e602kd1ywALCTEOZhb4+Ry1tn2wJvdmr
	 agH/fOH4/bfUW46zvWfqi+hZ6H1jff7Ewz3CNOsrPkk+KGom6lQpXWfH6t3w7+G4qZorV
	 jjoYZ61iWlTE6uxNZA7EjcthpKaixQ4VVZ1QoU5WLJgcKpwFVPnVERxRsDaF97XvJ6dI9
	 CQgwpQURn51U4SIRT78IvdJkfBZyflQUGDnlIARFgwLEURCU0uoG5y4mb+ZtYIRAOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
	b=WZXFoLQKjyS5vm/Ci5gqd7Z6eamFDEg9IMNz7e75u0u9PaogD5SlgQMbETtkU4bKbz5T
	 oYDGBqIJaBZjkNAwxEWa5hxJp2CAJIrFXssWRUhCrvfVvOdaLZ7aiDZJmKS5MtDfAT83W
	 QET4DIr/cgrp2EXbDte5vdR+PKJdnPW7lS4N26ReDc737JszdKcUaF1qoULFsbPYtlU6L
	 Pjqf8Z1b4wpQrlBNJl47QriPMpfT+yQPih+nxwpTGvYmJOL7EVA9vB254qDmmVEQ8/Ks7
	 Bw76jsHL+mtPJS3PH1S+Ab3PpCL7rK/+qCFrdm/yoAtnSLj8qOxTwY0weGXV2rBJqPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HYSr40wP;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC65606A32F
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 10:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC65606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HYSr40wP
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56c646b924so59663566b.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 02:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589174; x=1798193974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=HYSr40wP2d8McjswJR7OTXh34jFv4n1mzWoYDu1YDuCgzI0kf4DRZR0UVOqk2HlUd4
         1LYgUcqHn19knVTw7q1TzRpJvBpG0RDPFSAGBf1Y454X/wPEseax5zz63HhcZAyqkGfq
         XXe/gxYCXDX7Vc/VE0IhrVAimw2o6WX3XqkO5pw90BTbYjn0QJORIAC2LYKEv54LtHXZ
         CXMbnUfvS8bD6u+U6tHlbWB+qp6Q95FocszYfMfrDBXIvWQzp9zcjQQpLTkZOwYhqXvq
         cPFRIh1w5JVM9ZBtIHQ84H3W7BZ0v7Lf3jECkSYvO1q1DrYuhMl3HmFcceQ0tSg+TxnA
         ejgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589174; x=1798193974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=aj/iIT/+72PHlhO93+vPxStaEfoius3MKhy4H6tataHMPUmUjbG0Jg8bdBT/suJAbF
         bIRxjIfRW7EkxE/iN5+ciD1dGOtE4USsWcl8imB393UxecehPEzH5xI/17EmYTwxtTta
         4jDVf8o9Yjr4S5QYTn6is1lTgWA0JvDMUVg+JHbDYmVmznuFyzMWpdyCrjkydfMuEMVR
         H1bpIVSJneoXdv+j1nhGVoAjGNJPa5gFEcqhQp8M5PpwDMRdARabA/+fcx38hcwRqZf1
         aa2unTrnDvYo2HVTr+0FJXdD/FwtIEWcp3SakrGB1jHSO5qnJ2dXz6c4fO3Jps6gy4yn
         3I1w==
X-Forwarded-Encrypted: i=1; AL+hErG1OXm1It7B9657NJqqqHjk/60cJhaHSK5KW3D3NN1ZOdvcCHu8L85dkL0iXRzBnMoSjLoY5Szah/WX1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4J7mSfCzRuuvrXjV6dh9Zmfxm6k6iwxg7eo/dT3UNriQ0HzGu
	/SqaDrlIZNN0qncdOwjrnVjSs3E2CweOzBoTZT8tZZ7+oyb0qOtQKWfNG18V3YlZ44A=
X-Gm-Gg: AZFdTZcBx5qjP/ORgfplbXuz1k2JhZGDNb1hARsJVaQq6Dgv/RoQSINGVcPQmfxcxKn
	jAcBPIptCCpCbOeS9GqjVe0/iZZrcIHmYv8Ziso5ghbw81Xo7k12qKdspXQlXzvUMkAmB96d0Ae
	nIF/o87lxdP93Y9lUtR54i9k2wfq++7kBVDw0N9k9FqhNPfDVUsdLFXBXOAVfYDNYZL2MZdGzKP
	vjYzKvY+03p0Vq4rEaP2WP2f8DPztKir72PWHKvbXk2FVkFiysRWzwAC4GIrPAHX85myzkwnPxd
	KfybQrrAGS4IZfozTpFQ9S0oXcui3OVFe1o601PS9fyTVKLQU+vvP1jlyov0Rk1Cwyvuc6Kgtb6
	r82wLJSfDhxbI5iJ+sxahofcs8nixffVio8vLMkkSgDYrtR1I/6aOBBRAw3sLWFw1rMHyDEwAMp
	SS+ekP9H+65q4d5KOZZgJchIvRYR/JXFba4TT4rnjs1qsdbMEXYAG8w4UrASD7xWcZvjiAXgFh1
	NNV7RBYcAchpNDXvZbViblZ8HQpFG5jGe7hg/Rum5HOyvez1RocLq98gUzUi8Sa1dD2CG/hp04u
	XGVzmvS5wFIOONSwBsqvkqhWn2ZYFQ58eAhlVadC+wjX6JqMa+FsSyDfTGObQZJ06hmEqZ9LGE4
	koYwWHPVfl7KuaJ5QY0HoPTmAShI606TcmMQ33JSkBaGTg6vPGdGCUMBmE6Es
X-Received: by 2002:a17:907:1c8d:b0:c56:61d6:f8ab with SMTP id a640c23a62f3a-c56a37afcadmr370984766b.43.1797589173954;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:32 +0000
Subject: [PATCH v4 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-usb-phy-orientation-v4-2-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Phy tunings to be applied after lock are never applied on gs101.

On gs101, gs101_tunes_pipe3_postlock[] disables the high-speed squelch
detector when in P3 / U3 to save some power. In U3 (USB3 suspend) there
is no SuperSpeed data traffic to detect, and link wakeup uses LFPS
through a separate low-frequency detector. Disabling the high-speed RX
squelch detector in U3 avoids keeping it powered while the link is
suspended.

Apply PTS_PIPE3_POSTLOCK once the PLL and the CDR have locked.

Fixes: 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos USBDRD 3.1 combo phy (HS & SS)")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 71900530a785..74c48a3d338a 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1750,6 +1750,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set these while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.98.0.rc1.299.g237ac43ce3-goog

