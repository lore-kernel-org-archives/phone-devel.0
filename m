Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=CxrgnfXDGR1+0HHp4QpmqE8iZBnvQO5HNLMxnBHYiFBW5FPgqxYjj+3fVq8zIezBYZhG
	 SoWt75WOCfjj1S05kL4EiO+6jOmffJmhdBcCNmglgpk7M9mMFHXGb5AhCaHukcyI3znjW
	 POfG7bNmRo0IrZwFKLM2qjIh/ex9Tt+waj0+mGyLRwqi6n/Ou4WBYXokr9bJlWxEa5CAp
	 WlbV3rkrssgJXVkyuHYOa2mE7UZ9JEszuVK84BHD+qJZNT+7dzXOfWZ0yZfcwcPrmjZb/
	 6D/p9P/5c1GWmJ3wYvO93LNA7JRebsl90veB+xICbZZgWYsVJxQtTXzemo0zimigitA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
	b=DVzeP6+XYJIUsVfwSD6KyMoRr7E/32Sy33SrWFxjBgZ3uAnTfadr7LpcWom2UAuRTEm8
	 VQQnitIRbfqqETByR85SAE7+jtALBSW7ciHPRdy9JfxjDl44RCWER3kf4ikYMBecGV3iv
	 hSejnWk9++I/eYe/pm1hlDDXcNy1NroYmBIcix5pAYa2OAAm1IL9RNkQ//Kn5bFhaqjtl
	 hhe8YVUZUTe1sCM+6WGdRSRsh9pO5ZuSgxhpQp64ASJ5aPcbIS89qRlsDcahID0pppWht
	 oh0vXmZaBSoJG35nSlToOI62+ouWMMv5XYFBe4GHPt8+lvh1i5r5hIC7fSy3QuEsbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=5ddINsHe;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6144F606A337
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6144F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=5ddINsHe
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566cf8359cso145859466b.0
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=5ddINsHeoZgJBwt7VkYIjr3xrmedEiImxcHN5C240EbJmNzis2hPzlIK4nyDmrNHoO
         g5btFxGKU7aRbMjCNaqTXK4SR4DsxL3gVAQKambE/8o9UDVIoo10sQxU7HQjds65g2UD
         u6A3fhecDZNoHMdraPo5OmAeMSoc+ZzxyRl/Be7SUOCnNLoMYCBtg/NwrJjZYdwgk6ca
         R27GRkIWCJAuK6iFHgPTAp8BUF9vY9NQ0bbYbEbQsKzg7fAtZSgP2x/gdAGT2XL5kVpO
         UyCuk8vtFlSoB9ZpXTiWgHo57UPlKoPgSaHEz8G5XCcJVprRESEulonEm44nJ1PRsIP2
         YrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=Mazohi1kIPTOAB1KGiSDcekUsgzR4QPbc7VPpAioAU17wQKNb0viI1ChB8ZSECiwI7
         lDeyH/3Bb6Bw8arsk8YKam3iEZ9q4b6SlS/QJ0dKsOv8g79DIRtezs+4enqfVHcc97/j
         rBv4z6hHjF9aJQtvO/CoTAxpLEYshBNeR0GL7DLoLn5lbFZDaDokE8kym2+TfKLUTPD5
         XKmHpMLnKqkyjwbfmIoyD1sd65LX1r2qUKBatbDJL0ZiM611FyqA/iJjwaey7KXlSLTX
         eldCTlFQbYxrA06O/36/3Z3cjxI81E5vb2t40JTT3HRB89INEtNQ5cGrYS9WJMfWAdmt
         69Bw==
X-Forwarded-Encrypted: i=1; AL+hErF3H4KRyytPV3MoUm86puTM+CX0yFkvsksstcnnhqPxO4A2dt0R6kYbdejlZyhXxA3sAN1u5x74jxzhUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEwTQgYQfN3XGUbIEyi1cjv5ZDbl0XcC3uywZBo6DznftZzS37
	zkJBXBohgomi+4ia4aVnPXxB7EO400PIM/2qzk8cf8QSTHEU/9Tjq7TytEG4RW16oYU=
X-Gm-Gg: AZFdTZfQvPwUdusdFPnqiB8QLhtG4MqGga4qZVRRPks54qdS0kYIpe85hjYWvcQGheJ
	/9CSP53CtuuuIQVy3RAI9D1Iz6k4pdO2adYFlnAyTC3x/kG9/PJYteI7YbBl/9X3UAHMxtNKA1T
	Cdt2Or9/GgxWLlhnQU9Wzp1MleXbX/EQpCaV+LaQfooYRpzB9SN/4mZTGmW80U0GHmtgGG6fJJq
	/Mwuq7SogPGhh62y5TCoHOM+W9Hvh9hijQK045dTEYbAGlRYpRyfgk6ftmH09WK5FJfkdUBFL+s
	6yj2wUFBkyu5jXCEOMJLSDRyy/2MFaUs03GrC6gjJj0g4vyhFSr466ywjSVx8UlHQEXu30KCa7I
	w8nLpbJY+s2K9eg28MhIE0h6ZDsivdUGPxbksWGrRP7ERNOWiLu9Ayas/gDKzz2a3FGlN42RBC0
	Xbmgl2m79BmHyYrHqI2o86zyLOeDDTM1ZJiUsAEWuFpIycbHbTQyeB55ijHnbQTtD5Lez5D1ajd
	TFVOXnTcDl5XxU+jE/hTv+9ESDS5pEunW2VTAKisp/Q+AetsCEvGshKfH3TF0dsMpMiwiKgRLKd
	xW1gd4US915jBnwRhSBDGX1pt3GR+6fk87+gWW/4e0rK7Kr/MyEuTXTaaM4BIIxfh25BM1nCoBs
	ju7HmKgk06J8aMCn+K6h84obqft2b
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id a640c23a62f3a-c59ea7c064dmr169980866b.8.1797949942682;
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/8] Pixelworks PX8618 bridge support
Date: Tue, 22 Dec 2026 15:32:15 +0100
Message-Id: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OSw6DIBRFt2LeuDRAW6qOuo/GAeCz0kSwgMbGu
 PfiZ9TRzUnub4aA3mCAMpvB42iCcTYBP2WgW2lfSEydGDjlgnGWk37KRRKhaqRaNAW93iGZe4+
 NmbaiZ7VzGNQbdVzTh8PjZ0gLcbeBkgGJdl1nYplZnCI5VgSsFa0J0fnvdm1kW+L/xcgIJajFT
 RQoL4rpRyON71tn8ZyKoVqW5QfIV11H4wAAAA==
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3009;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=yzfPphWQzfA7XrudnysHHhOZFk69M5zrRrcUtfnMy80=;
 b=xHd7RFYGW+kXW9KAWlBgJT0/D+bh2sNnymHmM5OT0jdxScS/7UHJs2vKMF5RKe4HA+kgNnFR7
 1URlgOPqVzUDuFQME/EupxezxLbEdc4WKIMecM9eKkOssEN5s9k0sT2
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
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 +++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 227 +++++++++++++++++++++
 10 files changed, 575 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

