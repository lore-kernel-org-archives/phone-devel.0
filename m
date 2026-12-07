Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627408;
	b=twUplIzQUxEXGQkhtjb3j/Xcc1F8JC40uQaB7jsjhUy7/Jng7Z8TvniCdgYPQg+gO+bV
	 2fAuK5i6TnlzFjK3RVJZRNTcAMguDDHBetAteRPwSb5dLySQHleqv4/SepAuDaedVaHWH
	 R0m9RC1di1BIuhq2q2TyptV7KDgiu8pU0dBEww9U6YCEPKWr+5nU9VgDxjxbDCpGiIbKa
	 2FlEuG6tEpPoWAjzEWx8evveLoM77oIAGcE2hBgxK8CdizH5S6mO00qBE+XDxxr2DFDxx
	 siknKb1NV8cuRCbb8c0MJJsLstVUw21ntdxudHU1tdgHinWlEe7ieyxrvYwnmrG7bKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627408;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Wj6TczB72f2FtbTTL24PKYkkp7BqFQoJw2ficw3Mb4A=;
	b=liobuxkRQ0XIuJxVbhwu6xDI3hCJqgKvNjd3Bu6m2nfPIE+/MtQMLZPLeSYxyfrbBKjY
	 3curVGziYnTy36CXqYrbhzSvbkC8HGmzORxWye9bzAGMjk/wuzSQtkWokAWlcWtOJBgr6
	 YpWEJ3ou04AWzRa9IXPG1vLLlybmBq7Nu0AWF4rzd4KLwHwv1udQuPjTvDlK/J8tz2F0X
	 CQPnmsfwQr/qP03tPvakiBbjuFZXY9rlY8j4JhF3ANcokjRpnQApcErRGNfrBPF/7Ag3z
	 CG+p2lbM2Wz1ka9diZTyQAyX/IL1kT5wVi4R5YQoKyZjlgu9yRdgspeq9dZXn2LGAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=vj2621cx;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522C8606A31F;
	Mon,  7 Dec 2026 07:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=vj2621cx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Wj6TczB72f2FtbTTL24PKYkkp7BqFQoJw2ficw3Mb4A=; b=vj2621cx/7Wdz6A5V2TjQPPQ1B
	61/yy62Ltl8dhsEQr6Yt6inqiFcxu8CWIcvmRmfUkNfzBJzwseNfecYJWmuMeI7KbBHGyzP/IlBo2
	36g77Ee+XU3gaRvUBcqImPKiOaYqzzVpLlrnIplNhnVjUOCv+elEzv0nfjMUt7jourmM=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xaSrE-0000000GkMm-2OeE;
	Mon, 07 Dec 2026 10:09:57 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Mon, 07 Dec 2026 10:08:23 +0300
Subject: [PATCH 1/3] arm64: dts: qcom: sdm630-sony-nile: Set pin properties
 for volume down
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
Message-Id: <20261207-sdm630-sony-nile-some-fixes-v1-1-14a00d0dba79@minlexx.ru>
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

Add missing pinctrl description for volume down key (which is on PM660L
gpio number 7). The missing description did not cause problems for linux
in practice, but lack of proper pin configuration was visible e.g. in
U-Boot.

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
 arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
index 40522e237eac..c54f6ceb350f 100644
--- a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/input/gpio-keys.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 
 / {
 	/* required for bootloader to select correct board */
@@ -90,7 +91,7 @@ cam_vana_rear_vreg: cam-vana-rear-regulator {
 
 	gpio-keys {
 		compatible = "gpio-keys";
-		pinctrl-0 = <&gpio_keys_default>;
+		pinctrl-0 = <&gpio_keys_default &vol_down_default>;
 		pinctrl-names = "default";
 
 		key-camera-focus {
@@ -214,6 +215,16 @@ &blsp2_uart1 {
 	/* HCI Bluetooth */
 };
 
+&pm660l_gpios {
+	vol_down_default: vol-down-default-state {
+		pins = "gpio7";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-pull-up;
+		input-enable;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_NO>;
+	};
+};
+
 &pm660l_lpg {
 	qcom,power-source = <1>;
 

-- 
2.56.1

