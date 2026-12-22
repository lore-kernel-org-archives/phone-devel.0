Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.251.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965106;
	b=XEpsyVW3x2rpEvseAg579i6bCpRrYl0Ke/rdVJaE6nMtZNBc1yjJfD1zaJcFUtWRgL+H
	 nqUMUofVpJv9mkVP12rRG+vQFTJBEZdzi3+5xbMml7hzWy/Q0VAY1NLGBm/HCBzRkhDLi
	 ELYX0pur4RnYx+cDr/wg116pHD++BsBftYmPBo/fILGKU+OXlE8xzbqyN9JG4KTJufpMd
	 Q8OHRQXxLknBBRvv702Ii87TmSbem/WbPRO981ALK/oKUsol61UKp2/keAT3An4aNivfV
	 Gjx/TeWKB3tPOFV5Qkm2p2EAzvhQqevtC+/s5LdCu5hRzb4Ulow53jpM0C4vL24vCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965106;
	h=DMARC-Filter:From:DKIM-Signature:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=2FBz8I+jt0OxoyMBK/k8idM7+++Xc1NsI2AumZPdpOQ=;
	b=M57m9XNIb54mY8jyLptmDDo9KetuVswq2Y70RCH5F2HClczvm6bgzj8+VBYLpmj9BYjT
	 djMGkcS/j4x9AVDfvwNt/vISWP5Y1B6QebEQ4dXZWqTuRkmpWVU7ZJg7hlCfln/O9RnBu
	 mKRm69kSQmBCdVEaSCGiHnNgVnpfehMGMmLvbfhGwCceYBnwAhg4Z3RPCjam1P7Qfk15b
	 tSn7U/+v4pvo1P0T3/rkJsGWegLbtYQWE/taqwT4vQ9pkMYJvF9lsZncjAFk1YPtfEPVk
	 IHn/6a+Djc99HHvFhXfMr2RFOepypfwc/r6169l7gDCWmSt3O5QgaThcWsyPd9yme3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fhannenheim.net;
	spf=pass smtp.mailfrom=fhannenheim.net;
	dkim=pass header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=OKdfMyhx;
	arc=none smtp.remote-ip=188.245.251.181
Received: from mail.fhannenheim.net (mail.fhannenheim.net [188.245.251.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF267606A337;
	Tue, 22 Dec 2026 18:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF267606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fhannenheim.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=OKdfMyhx
From: Frieder Hannenheim <git@fhannenheim.net>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fhannenheim.net;
	s=mail; t=1797965097;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2FBz8I+jt0OxoyMBK/k8idM7+++Xc1NsI2AumZPdpOQ=;
	b=OKdfMyhxbcurPWI4s3LXWXzsGeOIJ5i7nt8DmFbQAIOiwnQusLH05TrlSiarOSVWuo6qvS
	j41g8omTYU6h91M77L8ZcQaxG4Q124AmI5HNn9LpzrV1SihtcvSOrKrqXUuT/p+PxCNviz
	OqQOdTWivgvmOgvMhn0x1hXizjMr+no=
Subject: [PATCH v7 0/3] Add OnePlus 8T
Date: Tue, 22 Dec 2026 19:44:22 +0100
Message-Id: <20261222-kebab_dts-v7-0-e4c102dfe4a9@fhannenheim.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XP3U7EIBAF4FfZcG0NA4W2XvkeZmP4mbFoljWl2
 2g2fXdhvRAT9nKS850DV5ZwCZjY0+HKFtxCCueYj+HhwNxs4ht2weebCS40cFDdB1pjX/2aOgJ
 Jk9YKJ3Is5z8XpPB163o5/t7pYt/RraWgJOaQ1vPyfRvboORavRt0vANCBMF7A6N9pvySiHHGc
 HqMuLLSvom7XmSPwyh7LS2Rl20vaz/UXmavyElnlDByvOP72k+177O3Vns7DkSgqO3Vn4f/+6p
 4n//vJkKpoO115QWvvS5+QKcUSc/7xv6+7z9IdyQi+gEAAA==
X-Change-ID: 20261015-kebab_dts-f13f9665e9fc
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 =?utf-8?q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>, 
 phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frieder Hannenheim <git@fhannenheim.net>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2886; i=git@fhannenheim.net;
 h=from:subject:message-id; bh=1kusKgJV+LiDGsPjqlH9JYPogwFxwyCabSeLVgH0HeU=;
 b=owGbwMvMwCWWw1h8YvtkuWDG02pJDNlaRwWv5qdwBtz9skCD8376/qn1bfOzHk54lnbG6vU86
 fgnhbm7O0pZGMS4GGTFFFmcp0v+sK8U1tEP/6cIM4eVCWQIAxenAEzEMY/hf75h7MwjMVbnZ0ad
 eV3+48qCibdufC77OaXk+UE2FrepAVMYGS6nmHyO1lluEiFwtnxmnOm+aeUuk3nMpz2TtzmgHJn
 lxwgA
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
Changes in v7:
- Remove clocks and power domains from framebuffer (Jianfeng)
- Add Reviewed-By: Konrad Dybcio
- Correct misspelt name
- Link to v6: https://patch.msgid.link/20261120-kebab_dts-v6-0-b7ec55f3d04f@fhannenheim.net

Changes in v6:
- Add Co-developed-by: Casey Connolly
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
 .../arm64/boot/dts/qcom/sm8250-oneplus-common.dtsi | 515 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8250-oneplus-kebab.dts  | 125 +++++
 4 files changed, 642 insertions(+)
---
base-commit: c41a863f07a2d6863b400bab877f609c0688a74f
change-id: 20261015-kebab_dts-f13f9665e9fc

Best regards,
--  
Frieder Hannenheim <git@fhannenheim.net>

