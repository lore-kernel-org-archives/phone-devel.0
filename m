Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704849;
	b=j7/jpXZYDHyLPdHJHBNuLksBm+14NHFRLfCHKHN9YY35IarB2ET31/ZcftcVzfU5xS9e
	 fzoJhtFmW+7XR8i14oQ1UpLkvgN8+jPN5QvqXiyj07JFa1cHfX8yPXVOKbqUtfP89riiG
	 jOTa2jLxfK1skbPsGMshQzOOkjqa4ptzmXOGrf2olIpXyAZGb2khysb5YZqaF67qz+4Z+
	 2RGK7J0np7P2XdTOgypKyFBLvNeMi5IDCIit4MsORAte5+v1KyKxjs1nDEjbeAoUb6gkr
	 kcm7r24I/gQO5oWIYCmcG52DRpBXzVQIBgmKThtzjuO0DaT1c2dXBGfs6bHmx0o5RYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
	b=Uk/KJXEVBrtQLHmDMQIF4JWM2oo94PvYu/PnJsEegcASxLYp8Yy1DAK3xhoYZIlm/XIn
	 hzWchxDb0gzoK/0LSc8PgFECI7WLC0iPKfP5Gk//9GDSgIRPvHp7e3+WzB7ApErLLwKCN
	 OcEv9LChwGUzkBs02QsO4qfgfHmMGTXOyGZXHyH7YAQXHfjGJEP0U/vACKX3GIU9di/JC
	 PjpoS0mLwrNb41OMJPqPQPMLbC9+Y9fwdGpWCcvLZYoDOFjZsYfcW/EC4bK3iQ8HUsmdl
	 oqS9701Q0/37tLGWu9lZEVdQdf3Li+hHdqS9lwHUPgmnrgXMVxsvwtDUFfqzH+bAESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=eacA8utP;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1446606A31F
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1446606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=eacA8utP
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso9032977a12.2
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704846; x=1799309646; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=eacA8utP/zaaxoXetyb0Px5f73x5jhT+uGeHE6bI6wJPOO+RF1PVkJ62C0qfNAK3VA
         ZSdJYS1AeyV1oRnZkRt1Ea2kdql6Y9bHpGnezy2aLBMlvEV7NDf7cBnW+7SyRdfghyty
         ExPQ9nCqAxyvAt/g4hPYLX4J1g3VSaoU4G7F04od2nQ3ZmTaV2oNkns9t4h3smRH+W+4
         R5ZUkA/rCitvUEt5R9l9iGcx6hqmBakysmJB2Y5Ipa/B+nE/+d5MkbEUr9CpbQO5S1OB
         vNeDEOX+I+ZDhiJbU8PKMWGuKz9yHVABTAoECoOD+Q9+Utu6lLuKys4thtWMgYYrO1Sc
         meIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704846; x=1799309646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=a9jigXhOhkThmJt2i7eQ9aEvf/RxWceRGGVXmlFnYXZzixiq1y/zWQpXdE60lR1bH2
         0ekFE7JASmFFdnaygweNQST/RV3li1axw8JPhFKwyNgMVofQjiyn3To4fdR/CcFskRwn
         JBLAGxIUmyXwgTqzEf1nZw2lxkfK9kpCr7t4QEl+Ri+qfrqXsXWRwdGeeXYfBt8Rcy6S
         2WPy5LEfORTM9Spgw9i0iZdW1mIsZV54z2ylmKccE/r0ENdz5HjH8t21IIIlrFGsUjc0
         uph2XYs1zrRsA8uh1/Uiv6PzQ0YYFus3di62rK28EuHzA0rT97UtMxq6nheaNgOzY3Mi
         GTxQ==
X-Forwarded-Encrypted: i=1; AL+hErECVpJIHzBoIHyepsSuXYkaiY71Xj/ZB2ypYc6wWf2CmXfdyU2xUda9LUlzM2RpWGWZLrcDKEAUOCS/Rw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjb66F0mlcqQ2PfSSmrOetnIXd+ieh0WwpXq+jcalaQ0NSivWp
	fAULTLHFg4E2kSehjPUUg+BBADvzaSo+ZouH+9n4k0RYgYTj3m25E6M6wnC2RiRAIs4=
X-Gm-Gg: AZFdTZe1V6QjwrL+njndUc3/YTNHQRTC8eWVibKidugPLtjhnlwmoFRxSpUJpiT3fNL
	YZfQ/v200+5PGs5LfwV2nOz1Aj50l3orPdYpV27U9V2vxnlFEwFM3izeOj8nwHSBVeS9QglAilb
	0jo4h8eFoqxGQJBqYzoEoXmLbVWh8/mG3zygKfGin7DlyYEOSdiEaMHuaDFtnwnUvJN6J3ZqEOR
	g6l9LgorUgVwVgX24nZGcibTN660JbW9G0B6gQmiHIDyo2LJHOGH9unvnyhrovXcluPILyd+em7
	o5aFbQOXNLAkTX5hTRBKUhs9/pyYfleUEp++KeIqJmnCqNYc8EGL3F7iCJZ3A2lHGmPRQg30BVg
	V7tB3xijBAt3mAw0xPcac+h6KqkwxOs4ywKgUB1Lax+yzKLBXVvBzT+aP+CJkZdAHOFh36L7shk
	v54duC511UF+P0Zx4yNuJVZzSaFQABwPcq2socscLywCCq7GIIFOyb4wINys/UCkL+PTZayE5Bh
	v4FTeNp1gRbZNqwORuMKOjVW9xPcsqLBP3ictFPwFnx3VboKe+VE4lsct47J1G4erqvDvt8KArN
	AKDr9zzIDp1U6829pEyGo3RJs2opiMLhiBKnq5vldi1XwGIljB7DS+snQRrpM18P98Mb5VvpqUT
	04m49XcVIisMiHcDSbGEqWPwGTtnsKe8CyrL8pCNdMLainTmyioIkxN/OCr3NznaLYipctOFpY3
	JNudCp3mp8LrcZ+E/y
X-Received: by 2002:a05:6402:2343:b0:6d0:e305:8582 with SMTP id 4fb4d7f45d1cf-6d2ffabc00fmr13821922a12.12.1798704846122;
        Thu, 31 Dec 2026 00:14:06 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:05 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v3 0/8] Pixelworks PX8618 bridge support
Date: Thu, 31 Dec 2026 09:13:58 +0100
Message-Id: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OyQ6CMBRFf4V0bU0HKcPK/zAuaHlITaTYlgZD+
 HfLEGNYvdzknnPfhBxYDQ6VyYQsBO206WLgpwSptuoegHUdM2KECcpojvsxF/EIWQNRoinIJUO
 x3Fto9LiKbvctu0E+QfmF3hsW3kNc8FsNycoBVub10r5MOhg93lcEWhStdt7Yz/paoCtx/CJQT
 DAokYoCKi6pujaVtn1rOjhH8aoJ7A9l7IeyiKYyJymrScZ5cUTnef4C6qE5hR4BAAA=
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3236;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TVZYQlRvWqbWgFPXnilZXMQ5RCCcdPM2i9dm1CcB+JU=;
 b=0AV8OOl7Wzu8RXAJw5OUxuEnZNQf5nAKVWapFNnblvYTNkRzm2LbBU0ksWibYrmP7yb/eX9lY
 QhRNecGzh6qCwTbQiFa/TPWuuQtglcgenxcpq8AdZzhGFIZw3rk1m3v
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
Changes in v3:
- Use drm_bridge_add() instead of devm_drm_bridge_add() to avoid double
  drm_bridge_remove() (Sashiko)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261222-px8618-v2-0-5b8052d07339@fairphone.com

Changes in v2:
- Move clkdiv clock-names to dts (caused dtb validation fail for boards
  where clkdiv stayed disabled) (sashiko)
- Remove | from description field in dt-bindings (Krzysztof)
- Track enabled state in driver, handle failures in pre_enable (sashiko)
- Handle readx_poll_timeout errors better (sashiko)
- Add bridge-supply handles to simple-framebuffer so framebuffer stays
  alive (sashiko)
- Plenty drm_bridge_enter/drm_bridge_exit/devm_*_action resource
  handling, following Luca Ceresoli's ti-sn65dsi83 changes (sashiko)
- Also enable SPMI_PMIC_CLKDIV in defconfig (sashiko)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com

---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge and SPMI CLKDIV

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  12 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 229 +++++++++++++++++++++
 10 files changed, 577 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

