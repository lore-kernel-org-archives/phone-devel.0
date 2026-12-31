Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704859;
	b=cGMlEp04Y6T/C77QjU5pt85N/1YO5QEdg+NDIMso9BAX5uDGzbY89zVrjR6ZK9fzx3ZI
	 m+9zzUtxO/vfYqZUlJi0c2CslM6PSByVBAfFG7x7s5ylhHk0mvo2x7iGILFflLPkj8JQq
	 J1IspLBaX3S+nb9Jmj2sXuizfBY5GKD/BKHJH/A2GVwpAqH9UzM98GgMuE0ZnyjMitU5X
	 tA4UGC4lBgmfdDdlfi7+OpA51VbKxM1Ud0t9y8BfhhicyqXvkxLgLqB19BI8hSFxXyE33
	 P1VO69ZAsaZB6GjGTc/J6UN3JxfaeCql9d0JAttjLApPjiYk387aDK34h7/JmThFeuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
	b=jYgI4O9EDKAe3+m2JNMjHm5Qu8pbK8SOnCEXSyD+sW095+6nrohUP3xnQR0lDPCVkCSt
	 9/uEX1ba4vjFg5JYePthYfPKBE3RMNZg+kgEuOECV88gm+MhsyKM/rVHa03JXF6ZZe2yy
	 RurvtpuX7KxZTBhJiYOGI3WG4vH5hioURdYHngu9u3dcgvfFbU0YqG38LUAHZBYL3MTfi
	 704kgJqsM4sCrSkJjE8LJTdrwDFs3sGWywvnpm91qmRZXTfUqA3tpH4XyY0emr+Tua39H
	 ixD8YPNfAZgMNDd/Gyq9Z72FxZ/MAqKjWUEH8bg61U/l2055xEF/oIiu4CAbRTJ6MEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DDB606A6A9
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DDB606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso6600982a12.3
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704858; x=1799309658; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=gqADqtmvGLyqAaxncmLYFdQBDbwNboQvOJc9CfnnATHW6wEIESZR8A1NdKCE4Mo5zU
         x5IJM9u5YiTR6LsIdmAc0gPJw2FuezGROFka+9gFPF2C/Jc/V3r0WTDxqzLKAvf7jgXR
         gnpx0aqiQtC3gyPsRnMAiV6v8mS4Ciyax7pvDbYPIkw/gbr6j8P7/be0maNx0odKPcT0
         fZwKduAGFbDFYoJp2WP9TAwtAr6tx8+UcIts/jM2xgUdR17N4mBmoWORiNo4F/YkHM3t
         +FL6eilhteHnsXaEWCjLz62lK4Sms9gwRCdcoLz7UBYleBnZEAHn1cNH7/wBRzdXcK6w
         7blQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704858; x=1799309658;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=aM2lHLaM+e7mJGEdznC1zmPdAiaYQFz7cGHWxgwXKGLs+sr/VCwY37Z+BANDKe/mbc
         F21zqDvEYhBX0NB7kf1zl2AAYjqwOoOv/5Knuawid1+OGXqljcr5ic4vl9A9+RWRJqli
         r/byB3/lankMVKMlZLeV95sfJffoUJL/7FvedWlj8aYDxgeDwd97ZOJvAGYMZbrlrdfR
         AJQCWR0OG7fLuiybpvJ4PuwPFUllagadtnBj/uhOk9YtS/yzKNlRDqZ9ojVCv0t4qUF0
         JYWxZqcZX8qcdfpdmBd6elGN9rkllGrOQnxxozYYDGWvlyRUsCWyn00MHUC60oXjMWsx
         ogIg==
X-Forwarded-Encrypted: i=1; AL+hErEZhk0EZfMhumm2LrLVJWimLPluNHxdeAIr+fX0sASucf54GB8ppDFbymGQsABoAu0bp8lISR+EPHyLBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOA8sG2xXESq09CFi1z8+xWKrfdVZH3heUuE9QmLoe/PpwC0tc
	oTuXj5rXCjXlB+9kpUUNRpUrfcQd7eVEo/Ohs1itD/AqU3v6HHVWBTUg5R/Q1074gUU=
X-Gm-Gg: AZFdTZdpfnUVkIi0Kte2aWbONqW2lPZgxGYLmlblnNDkh7qQEf4ukU08sQ7WEMeyF+2
	Er+iGMoqRh3JBSllGLR3qbPVd5QAMVHZM9hyeD5s3mpvoINMJxpxXEaQTqCSAxM+yVuJDF1h4lm
	KUvScAFonb9tPREHMRPdhMcp3DMpQFkXfAz89rnSKiWl/zFKKuUzzz8p7v/XBl/Li39FYKHot6k
	Cku/Akz40AHkdse0ZgIBuRHOykjhF2q32k1dXYD05SaRkkxnyuHo8XECEjQNHj/RVoyM7Y7GYIk
	HuPgRSHB32C8MUxa16ktNhbyT1eC+ymeL4D+ruJPchczqc0JXBp1REjesD/cGPI8abaU7e0J1J5
	vPnyjRKd0x/rXlKOyjc2hP/5Q2L6ooGbKHLwxNucQq5tAolT0Nc3pDJOkXUSClXbaXr0qtFIF2D
	03Fteh5MwBnhzTO8U8QuhPLd1DOFCaNAKAw3a8M6bhXK3QJVnNK8iZKSDsJbj8eaGSQ02zhByIP
	M5vFa+0rFvCjIJq2FyeXdbMJ4VyNG5LlIPixnJQ+rO3ctEYnOltRiYu2HpvFONtn2fSAGKZwZyR
	4huxyqeP5DQivR0gpRm3vFkNhYBeJ3tyu8+e3HfOgfNAEuiBZL9OlO+yfoumL2xpZYMzG3E7k+c
	0kCOEM98MKpkvccqU4K+k3eU3o/MnNcYhfSQGLxk6vGkOie8FLPeXhdsfMnlV2836vWelNmQ=
X-Received: by 2002:a05:6402:1953:b0:6d3:12f:305a with SMTP id 4fb4d7f45d1cf-6d3012f3095mr13901728a12.12.1798704858049;
        Thu, 31 Dec 2026 00:14:18 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:17 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:06 +0100
Subject: [PATCH v3 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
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
Message-Id: <20261231-px8618-v3-8-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=hLclEfgBGChRC5ZlMolWbL5r1rtVaD96ikC/8rXcP/s=;
 b=xu4VXZtNgUlzGusBPi3G1on1L800ecZAyQVhGlgUR2vN7R7UElLEL6CtVkRGK8FMjYV6Sn9SG
 GM7iFTmiMEHBNJCie3My7n9qs3mn3m2leUUDJ/foRYwUFvJyy6k1R64
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.98.0

