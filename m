Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840155;
	b=qB6A8M66FK6jd9uZSfN5AyW7QuuOUT+kmbI6tMWniyRmDQfUiXZY+5Ns02MyqdjHrayp
	 Ae6ysKG0lLNacTQrreY7bm574jjvV0/Fa0hxctxSy/RcdX3TTnRuBibz8Lun7ng4WFwOa
	 gHlqXgB8eXtoH/UPZzwDtCofqSs5uOthKlYHXGsFWF1yn+DRLQvR0D5ndVN+fHgT/1zEn
	 lg9JDPLF1QfNdChg+SGZAG2lCLLLlSPwoQTOjXko3Jj/L1pOiHMBytU8CJ5bD83O5yA8P
	 jiw8GHy9jAFwHDA81XFK9SAxUcQ8UVa3kDbTdhvu418m9mnkHnm1rc6+sr1A+bKTESA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840155;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dpHsX2lJ2TPK76PXZosksMu+5j1IJ17bT6pdkPHQ6fg=;
	b=sATO0AYqC787UbUXRsSnfDzAmyO0L2vazUmYWIKR6iHn2fFP+AwI5E2dCfjn8oYUAv1y
	 OnrAU8zCiQbCOlCxK6XRNvFr06M3YIXWeh0UJ6n+90AH3qWnhbTuEPaPiHAqOoJzFVMPV
	 wM/4InKKNFofcnZcToD1e/fiaHJ46ubm78NIX6IRpgKADo3xSpXNIdWdz/ih9afStNZnD
	 VlU/9/AfvoUZQbDekmRvufTgvlqtUO9BbfUIqO9n758bSx57B5zPXEoeC/Hck5LgObGMb
	 A2aNLuzc6CJcw1c+JcvqyiFt6NKmlBA5z9t9tr0ob/S9kTr4nRnmdzwThm4vzAisHYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1xNKvvm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A22606A696;
	Wed,  9 Dec 2026 18:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1xNKvvm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796840154;
	b=neoCCVGsZP66PeucXC2SOoQhCcVePiQwzJBk1PRJFV6VxEfBXjIBlIH47xJJfJEIAkVi
	 d9VwCop5h+vUIWZM8JhrwhloF+YiARe8dUL8KfatAAk9x7Qq6SsRi4QCywMp8QxPDOd+5
	 jjXwaHUqvOb4aIysXIZ2tXuHOLNnbueievVJT3mCogI+m8AucLNSE37m43dincCnRBs+J
	 4/MJ3c9MMRemvbIkMNe97oSuVJfVciz16ndEZ9esdbuRgkb4s1pCt1uymF4ft6hvgIm8Y
	 R2xJilIUI7+lqASTAzG2z6MgbG6id5ay2ppGVaKCujZqUVkNvanUxwo6Bn7lRxUR59w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dpHsX2lJ2TPK76PXZosksMu+5j1IJ17bT6pdkPHQ6fg=;
	b=HeDML9rVOs3n/BDRyztiLXO2AejdAQbWbvmCYhoSGnW2ALeb8Ed/p9b/gfk5X+Avhp7/
	 WYj3woKvvkwuKhiqM0bE+IRUAVOnrDlqXrUiBlJ43lUgMok06PPSUAjsOTlzVaH/218PQ
	 Vb930B/ZOqEsoGw0yyLtKOIQpoAOq/zn/odCRM4bYapCE4r6dt/8OYlrWnqWya2d/tlQH
	 MLWSR8MLdymHxeIgYZ8EFR3D3VW6XqvBnKaPXoklFAYE7Abxj1/QdhvGbzufpsgmgNw7M
	 qJCAA52sz4R4IUqKUI8H/Pw5juBncCLPDpmQYcR4TDGN05ED7DAnD1F2oBV9cRMSDKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 40B221F00A12;
	Wed,  9 Dec 2026 18:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840154;
	bh=dpHsX2lJ2TPK76PXZosksMu+5j1IJ17bT6pdkPHQ6fg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E1xNKvvmoOWeLgkQOpWeFpFVBVUrjwEr0Zc17NHI/Xgpd/pW5/fYKLAEUcv38hKZN
	 jTffeW/FQUHGnDkd7gnBmQ4o1UMAfbe9ZJquDzNgTvYFrZa+vMFNW6SCdy2mb74cXP
	 yMI8TXIo2Bl34E9wn7dqC/uhh8mjm2Aqb4jW42NafzEC/av+gnDk03RYfmwE5h/S+Q
	 F12KUfq8T0uPHvdVpeLCiqPCk34SZzwMGBbhLlfVNE75s4PDURcl11/VR7u7ITyq6k
	 18CCvuOmZJJzVM2QpDw1mFzBP+TqY7hGfZqOv9b/wVMFFg4Uhnsv4B/6XKmgtSId9J
	 AdJzJKZpyf0Ag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C70D851AEA;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 19:15:50 +0100
Subject: [PATCH 5/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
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
Message-Id: <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796840151; l=1881;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=ZaV0tP9TZgvOf2Cb4nUU11SMJVFljOKPhGh4BtUQarc=;
 b=HM+pGCBhPTlDsqJ0b3sVS+ec4p26qr8Lpy09TUHWnanece5HumjnI1DW0r+BAPImYpQysuxb9
 ctMt51zf21CDN0x5PSRClz3wx072xoERYmPeOB0Y2mP+f8u6pxNrpWt
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
and move it into place. Also drop a comment that asks for the splash
memory region to be named "splash_region", which its node name is not
and does not need to be.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 24 ++++++++++-------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 7c9d80a39be8..36c90ac86b6a 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -101,6 +101,16 @@ pmic_glink_sbu: endpoint {
 		};
 	};
 
+	vph_pwr: regulator-vph-pwr {
+		compatible = "regulator-fixed";
+		regulator-name = "vph_pwr";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	reserved-memory {
 		xbl_ramdump_mem: xbl-ramdump-region@81200000 {
 			reg = <0x0 0x81200000 0x0 0x280000>;
@@ -112,10 +122,6 @@ dump_display_mem: dump-display-region@a4a80000 {
 			no-map;
 		};
 
-		/*
-		 * The bootloader will only keep display hardware enabled
-		 * if this memory region is named exactly 'splash_region'
-		 */
 		splash-region@b8000000 {
 			reg = <0x0 0xb8000000 0x0 0x2b00000>;
 			no-map;
@@ -131,16 +137,6 @@ thermal-zones {
 		/delete-node/ pm8010-n-thermal;
 	};
 
-	vph_pwr: vph-pwr-regulator {
-		compatible = "regulator-fixed";
-		regulator-name = "vph_pwr";
-		regulator-min-microvolt = <3700000>;
-		regulator-max-microvolt = <3700000>;
-
-		regulator-always-on;
-		regulator-boot-on;
-	};
-
 	wcn7850-pmu {
 		compatible = "qcom,wcn7850-pmu";
 

-- 
2.56.1


