Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=b9ILhDJU8E7wbaL8t7srG+wJ4+O74dpj8jr6VonGpZbvhCJqnfSy7as4k3qJc/u+qwYu
	 au5l8qe9/XXs5lTtS13xGIu6xeJf/Eikr8UdrAgU7B6V04lUg101dY3P+TdvA5niAbKqm
	 kb2617Sg7i+m/5U1GkOsV2OOHbRv6kWEAnteTU6MWdh6aTNHkhDZJWZucEB4dvBsII7TO
	 8reNvBoFrrT030EDhBQ7XfytqHxgw8zOtr33fVCswzFjTvD1utuJ97ChEgx/IL9TYlIqb
	 in9ezrZsLKoj0DilWmstc67IjMYYtzlkxQqkncIItgXos/RSsyxYvpyqX6OeCVU8yLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
	b=ixjL5fcQw4ecZKFrN4EvJtWaaTrqZXFezp2Io+GuKfbz7g+rO33CGO8dstEI4m1ylx+u
	 DzgAhXO80Jkz54j9pAhr6YrG6/iz9eUJaGxpjyMh1bl6Byvn+VvqTLwo/tAlWB59XiPL4
	 URZ7rsr6rnMNXWNsXA9mcSdGrD2oXgQmVeP6ATUpj5aOsE+pRhVZFQBhFTok+GO5qZGTP
	 XhrOVNCE9e/87OBcnaPmfI1ec7nFn46/tYrE+Of7MxULP9rzi7g+GW1upaFQx/fn36PcM
	 Og8ObGPgEjd0JbnW/1IVilvFyHdmDWHtQ1qdCvCsasaE1dAxJmAkx3RDT2/hLtcZLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z6oR4tBO;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C06606A32E
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C06606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z6oR4tBO
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56b64846dbso201312466b.1
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611990; x=1798216790; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=z6oR4tBOmflmaojHauj1hI+eOKs3XdsVvwXLBppIxhaeaT722R0A3qnq4Zo26ct6lh
         HKdMwhGww4mDEFPYD10RsWjQKlg/JJYuAQa31lqAKPrG//7CZET630Qox3PpUx+U1XNR
         RFx9iKw1T46TIjQmZiQrfCc7ouE+VAqn7uZ7RSP928vzf6XzFGtDol1EWT2l5R8rKOrf
         xMID6RFiPPcy9nWsNykN2H34S055PV/NnGAWCWOhfL1MN0hGAseXK4wW9P53UzpOlZ7g
         8HuRhf12mfUPrCp12/+Msj3qGhgnVafWQuygMiYWuAR2UTKsdtAgVYBgy3mPRd+yRd5Y
         SxcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611990; x=1798216790;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=Oykuas+5GS7LgL9hzz0HNFTLSPN1Vx6BaW7/apkUvkFRFssiifW8w9hhiTg1jqEFpM
         h+SzvMLTIrfgqgVlZZiiB4pVIRMbYZOzVvfyxIq3Gg2pFXE5JCyG5R9+dVIJzzYH4uLX
         JczuRMw8a0aL/NaIiwpX9Z6utrEqf8C7Ls0OzmlI10BiCNlv9dU6w1uh7SumQbJbXnIE
         vdS7eH68xNKpVw4puBLCgYQgTkYY50tDqwn6Y4eH7aDj3XrmOoHg8fWTa85keLLA7I0Z
         uxGWBQpRFxeOfXT9k2w4FoMLHwFKfeUurPy/tmysxGvMdqe4dHu9F9PBst58W8XAtPoH
         +WXA==
X-Forwarded-Encrypted: i=1; AL+hErGdCJHZ4tlEGmBguug2HZtgJ0Rx9m+/V5Me6+FzJ8zCwANCS/F1lqxISf3RIfDQjs4KnVFW1ZLfoK8kFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEG+Nvfh5B4SSsfrCWlQQKvB+DiUcTH3qaBjMfej9EKqAS2ciSN
	GNNFkJutRrV89PtsDZnkbhVp7+OyMrLiWyk69vtIdgJBaHvWmR3tDbxONQq578UBga1HmviFlsf
	dUE7tCMaraQ==
X-Gm-Gg: AZFdTZc2JgJvkjZbM65EHnUc23heOG4jqc3xXkcKQBEu78EIsZq4amOlDRq5Xtsbl+r
	NKzKFrTmkV6/piNchzIF6E3aJ4mTwsVOYEia4K2TFQ7a9Q0sBNqzKiP4FpG2tN1oG4MuV6nDulE
	npTNoyD/dpihxTZs97460X7AoZNrMC0D7ZOxpJ9WlUDZ5eZfuH5auTrKtUlJwdG5mQ73H1UNFuC
	IfPHVz4+2izQNHq5tly2x9r7EVp4/Eum+OZYsYTwiPNeLJdg+AQ7Rb63lLqI3OM5C9kWbOQ/U0B
	eVVb69CbCpCQ9EvvkhP/V1kiQDioGrBZ5yA/3YdXMGGBo8Hr1UkDMGLgEmPXr6zQE+2+XXqmLU9
	Ixh0MAOnAtyFvBZFG5m71eQtjyk06Ev3D5lAorIrZ9CqnNW+zkG44aBwyw5ZL0JeummuGAp348Y
	CD2nNsFRF7OuLbE2FLP5wZrf/4YcS5EzonjomNNGmG6Cwws00cNqK5rPXH90lbAnXBmIMt8PPu6
	3/z1BxnjZ8SlBnfiLk3iagog7e3dop552BIZOBuS36hRkg68yqjDbuE0fAc+5nJVYAqtO1HQC4R
	NEyUkUEjOKQ7QrjoOiArM3O0mcdQAe/UMzM3uyiBWtCPgs49tTESClBIlPSkygCuxgYwX4fk5pq
	/qNS7I35jVWwwsmCEYAPjPAx8bNKhpjjVFSiqXZkW26XS4BTEGw==
X-Received: by 2002:a17:907:d2a:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c599146fe93mr40043066b.17.1797611990483;
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Pixelworks PX8618 bridge support
Date: Fri, 18 Dec 2026 17:39:38 +0100
Message-Id: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEfyXscwNJKKn1V4oPJq7tFow2GyUg/
 nvj5Wk4cGZmBcZIyFCLFSIuxDSGAvomwH/a8EZJXWEwylhtdCWnXNkS1nWovO2f6v6AIk8Re8r
 H0Ks5mWf3RZ/29mVE/M3lIZ0auJZR+nEYKNUiYE7yerHQbNsf/kFmVpsAAAA=
X-Change-ID: 20261218-px8618-6bde0c6f9047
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=2289;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vqnFWe8rEtYn56oRK2W82PIneWf8jDAbdA7djRA7uEs=;
 b=Cy1u6s3psKEV6R5KssR70PvooPNpuEDNw/Sbgso+7s9J4lOF+zcEUonFO/M86J6tUJvBg/3JY
 Vb0RnLZS+jECLjeltR9tmjCYvriNQBXGdn1ZuKwKcccGwZhptA67WDU
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The Pixelworks PX8618 IC sits between the SoC and the display panel. It
can support lots of functionality for various kinds of 'display
enhancements' and can be controlled via a one-wire protocol (via the
'wakeup' GPIO) and via I2C for different functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Worth mentioning, the bindings rightfully define it as a i2c device, but
the current driver doesn't use any of the i2c functionality and is
of type i2c_driver. Comments around this are welcome what I should do!

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  10 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 102 ++++++++++++-
 arch/arm64/configs/defconfig                       |   1 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 163 +++++++++++++++++++++
 10 files changed, 504 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

