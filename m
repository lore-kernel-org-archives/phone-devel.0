Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.251.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644976;
	b=YvDy+q1fBlKdXBBfq0C6LMNGo3A5Bluyh5Xodrg7q+Npga/iKZyt1iS1ZW/NVcGtLBmH
	 mB6c7vflvT9BO9e1A5j4aaVw7FA0tzM3Y1QRl8cxoqLDDhhy5y/WWJ8gDuuepqurjOrar
	 dWLf2RgOdix7nEtXowjzMpu2fdhNY62cVU6N8840GdVjOWQdM3K4xECfCnSCgtzuHaBOO
	 W90O1XZy+h4JSWVwz1Xv574ASDCzW0PHYI/VIZrZx+CJlAdhYVfnU1t/ly9llrQnaYLmi
	 pm7m66kwTwPfir5YoT9hzDJbsBGHP62xff7SNqH/VWetYx2R8IZHEaUgafbA63jZr+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644976;
	h=DMARC-Filter:From:DKIM-Signature:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:
	 X-Developer-Signature:X-Developer-Key;
	bh=CoGvYGnqA2te0igsCpOf/whczb7ReiAAjD6oJq6ZpW4=;
	b=tG+D0CCryBbh0Iw0nVo8v1nbR4kn/G2ctmhgHX7rEJe8q63uCoNabe9A68MfIj6lacRJ
	 gSn/uBPhfY/QysXM1e/Ct6edMaIZMmjt092r9I0EQpud4EoEELzKa1/+Ei07PynW7jnjG
	 C/wbR9K2PxbyClZ7rdHf+//R3AGzji3uCYaPEDNffqks0EaHTf7YwJMUWZmqxZF/xHfL0
	 8ueADbCv6DOEVsMil4LTGlarlB2VLkvMGCK7KYLxzWY3kThq1X+U1zhXOUoK6kJo15RLE
	 wlBx3eO/X0TRtsiKzKeI7LwGDS2Pik9h1cAerYmSKeYUimbpAPfXryJ9JScQzOxZ7wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fhannenheim.net;
	spf=pass smtp.mailfrom=fhannenheim.net;
	dkim=pass header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=wV81l1il;
	arc=none smtp.remote-ip=188.245.251.181
Received: from mail.fhannenheim.net (mail.fhannenheim.net [188.245.251.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC44E606A324;
	Mon,  7 Dec 2026 12:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC44E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=wV81l1il
From: Frieder Hannenheim <git@fhannenheim.net>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fhannenheim.net;
	s=mail; t=1796644967;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CoGvYGnqA2te0igsCpOf/whczb7ReiAAjD6oJq6ZpW4=;
	b=wV81l1ilQ+/bD4s00wlPwA2olU1bkIf4rVO0fenFAQzneXkjMCL86Rku2tgml2+14vLGv2
	5ip39FwMkXTnB0ivjVuXVxbn2OFMwbEbvCNMSc5VASsSHAoOvDuRupdgMUWwd4IHQzuwHw
	adl3F8qfHlOH4mM9nqvsf1CR0YSnvWQ=
Subject: [PATCH RESEND v6 0/3] Add OnePlus 8T
Date: Mon, 07 Dec 2026 13:02:19 +0100
Message-Id: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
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
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>, 
 Casey Connonly <casey.connolly@linaro.org>, 
 =?utf-8?q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>, 
 phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frieder Hannenheim <git@fhannenheim.net>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2698; i=git@fhannenheim.net;
 h=from:subject:message-id; bh=avoqPU0lYFpwo1z0PPo5fmv0Aa4/xLkjPpKBOzEhjSU=;
 b=owGbwMvMwCWWw1h8YvtkuWDG02pJDNliCwK27klxuOsScnIlz8f2XbJbZ7EwnZq9KEkhipPDL
 mm93JLejlIWBjEuBlkxRRbn6ZI/7CuFdfTD/ynCzGFlAhnCwMUpABNZ9Jfhf0S29myVC+zzTPU0
 vsxZoy7odC371lUlJhZ1RlcV2699vxn+iku4vZHvL1u+YnPHzyyWhUF3L53cN2eqNpfMatNV297
 d5AYA
X-Developer-Key: i=git@fhannenheim.net; a=openpgp;
 fpr=439719F83F79132C2F57FE216C0173C8B7931E53

Adds a basic device tree for the OnePlus 8T (kebab). Common
values for OnePlus devices using the sm8250 SOC are defined in
sm8250-oneplus-common.

This basic device tree brings up a framebuffer, UFS, battery monitoring,
volume keys and UART. Further functionality will be brought up in
subsequent patch sets.

Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
---
Changes in v6:
- Add Co-developed-by: Casey Connonly
- Link to v5: https://patch.msgid.link/20261117-kebab_dts-v5-0-bdee1c9fe351@fhannenheim.net

Changes in v5:
- add Acked-By to dt-binding commit
- drop pon_resin node as it doesn't trigger keypresses (David)
- drop smpc6-regulator (sashiko)
- pm8008: use interrupts-extended (Konrad)
- remove vreg_f from -common as it's not used on all devices (Konrad)
- Link to v4: https://patch.msgid.link/20261019-kebab_dts-v4-0-bb6db87ff15f@fhannenheim.net

Changes in v4:
- Order my signoff last in commits
- correct sorting of dt-binding
- Link to v3: https://patch.msgid.link/20261017-kebab_dts-v3-0-5fc3ca52a383@fhannenheim.net

Changes in v3:
- create a new commit for dt-binding addition
- reorder /delete-node/s in sm8250-oneplus-common.dtsi
- remove prototype revision msm id
- remove zero-value board id
- reorder pinctrl properies with name at the end
- alphabetically order volume button nodes
- rename vol-down-n -> vol-down-l
- remove zero ecc size in ramoops
- add comments describing reserved gpio ranges
- correct pm8008 pinctrl
- Link to v2: https://patch.msgid.link/20261015-kebab_dts-v2-0-e783463bffd3@fhannenheim.net

Changes in v2:
- Add dt-binding for oneplus,kebab
- rename power button gpios to match sm8250-samsung-common
- remove unnecessary qup_i2c7_default and qup_i2c7_default nodes
- remove qcom,kona from top-level compatible
- enable i2c2 and add pinctrl to pm8008
- remove unused pinctrl node in pm8008
- Link to v1: https://patch.msgid.link/20261015-kebab_dts-v1-0-1fee1204a18b@fhannenheim.net

---
Frieder Hannenheim (3):
      dt-bindings: arm: qcom: Document OnePlus 8T
      arm64: dts: qcom: Add sm8250-oneplus-common.dtsi
      arm64: dts: qcom: oneplus-kebab: new device

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 .../arm64/boot/dts/qcom/sm8250-oneplus-common.dtsi | 525 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8250-oneplus-kebab.dts  | 125 +++++
 4 files changed, 652 insertions(+)
---
base-commit: 330fcc4f3d0bd303fbd9e2461dfc10ba893768fc
change-id: 20261015-kebab_dts-f13f9665e9fc

Best regards,
--
Frieder Hannenheim <git@fhannenheim.net>
-- 
Frieder Hannenheim <git@fhannenheim.net>

