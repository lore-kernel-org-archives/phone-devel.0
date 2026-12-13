Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194024;
	b=ePswWtMf5CQ/7VmnWXhPPyIaC34ZmwVWct/3qHfI2+qWm6Y6VYpfuRAkCunK8x8wBPJq
	 efpchq1gOk+LW+6lWcnvPiUd5Dz2gdiBdlcSzFcsimufx+sXhZ8kI0oqkc3V0lwKMf6Sd
	 RfHpOQzdK3JnXdrN+X2x0d2jmQJsp2qR7Cm9kffSduYffEJbWy+2Z7PLydPsZVuGpCxs8
	 TQaoyzSYsHifgn7wTGrkOQj6BDvdFqX2GwyrIcB5VRMeoL0UVefMfowE4Y/tEZYP0xcAB
	 1kZwmFTBndLbws3zFeco3a/Xqm/jtl93qx40eZDEzFUWw7NdltZPCD2ZZ2+1dnecshA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194024;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5sG2RMNKj5IDM7Y/gDvwdiHu3v8OZUq5yZ7WWiaRSIY=;
	b=5CZ+Y5zn1/XJNfldoxoITROdVS8hnXVyFf8Vt7In19r34OjSqNppFSjKHtACgq3fC+2k
	 pVmJTT/Yh/TwHIZ3khbTZvE1X4T3kYza+ccaSqno1+p46qEBxzYQem4rtM9HybQMIp2jg
	 yJDX5BnUqGnstYBwjRH9OXwdJC7RPRm46CsWcPSKa8K/nQZIp9jdNtLHwOVTVkcmusCkK
	 BdZgxoOoXFMUeqyIoVK+DQY4boAli+8cHy3MqxZmVE6al/+sRXWMgC+jaTrvZC8Gdg43b
	 gjLyRJDlgzhN4WLSkTLJZZ/TL2K+eJH7rJiDPDN1c1vLKkgn4vaBcn4Bgpw16HCtYKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipQX+UbC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2331606A31D;
	Sun, 13 Dec 2026 20:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipQX+UbC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797194023;
	b=mhGfVguSEz++s3TrEnJ72m3vD1STmJZpc/tBJ6jDM6AcVD/Dmp2RkO8FtG5CzbGhu4dl
	 ZiPL2jZaRwBb9Nc9rtBx15VZBh7/qErPR5qBMXGOAumVeYdPHvaaALRoeHodCJHRFA0o1
	 /FEvm5awbEogTmg5j8/WaM/4pnMBUbuqCXP7ag2B9aW3r9e060Kht6JTHiRxcpXWrBPz2
	 saKeeaK/et3hu0vRzcHv/kubp0bg2ryduBYu02N3SHxZCEMdAOoeojbaL4N+dmpt87/xt
	 +rcBbNUS+ZscHEd9IS/18UgrXMft5lB6JDnXb2WP5/ZqTcDZBUJSzlbWM6GZ0QkvHZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194023;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5sG2RMNKj5IDM7Y/gDvwdiHu3v8OZUq5yZ7WWiaRSIY=;
	b=uu9JmD6aoujSB0Q8WevlDNQJoivk3ZJSC3O5iZmU2ihj9A5pWlpg567R+NVnjSfsheSJ
	 PXQ5Hoy8COd6GUz5e20T0ThAU621Dry2AQ/nPN10faqvkI9iNPcmfaVTi9HIChB3ZKyK5
	 i7Mtdk+tmCey3Aet+2V1ix/jv0HAzekSvVNvfBJAdPKJusyrJqwNc2IECPade9MZK1owr
	 qPN0blQuAl65MF0pV4DkPvhCa9qYb8IARlxO/E5c5h0lAi3NZpFLXgDcPcoCQexj6wIne
	 qadAqs28FCM8bGzhqQAHAIuQlrCxDKJy4clzWqHrPmN/L6FZQPKd31UbtsVxzQK1Pww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E35F71F00936;
	Sun, 13 Dec 2026 20:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194023;
	bh=5sG2RMNKj5IDM7Y/gDvwdiHu3v8OZUq5yZ7WWiaRSIY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ipQX+UbCyM+OGe6VfyjmX7LVN2FQMXEVh2XHsIIrwHTdiHfbnuUyLjAd/imwkzMiw
	 /Sx/7K6UtdTMZPJQ+ckLDoYN5MYHyX51arQ156Nbcj1fXkzodWx6gUW7vMVfTLu9vU
	 zdNhYFgq0t5BUAAiM/QRA7ifumpyAB9Ce79XANIaBFpCOLeTo+WZZvbe2PdFpE32Ar
	 VPuV4e4h5+9pa+t+O9Q2EReI6/3BInHGDBmjPmGbqlA5Sz6zA2iaUIyuHarvndsOrS
	 8Nlkf/oC6x52D6VBxwav7aZLzDY34N4C/FgnuwNKqKP0Tx4Am8+rIC/lz/0puab+AG
	 u58GiRwsq9kwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F47C53696;
	Sun, 13 Dec 2026 20:33:42 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 21:33:34 +0100
Subject: [PATCH] arm64: dts: qcom: sdm845-oneplus: Align battery design
 values with BQ27411 OTP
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
Message-Id: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJraRGr2JclPKDNaaQmUIkh
 LtTdfkt3ttIIRFKt2ojwRI1jqnAnCoKT58GcOyKydbWGWvOPCZM71m59TlDVkaCDCsHoLnWl85
 511OJJ0EfP7/x/fG3zu0LIX9vtO8HuXkW/noAAAA=
X-Change-ID: 20261213-oneplus-battery-energy-cee4907d6a6f
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3491; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=b0HfgECitlViCK8p6g8O/LAq6ETcdAJfJdcxrHUCMV0=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHwElDX3VI4SZsuJKKZj7Ega9h/GlTjQUy0La3
 hyxDnQB9CuJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax8BJQAKCRBgAj/E00kg
 chsbD/9fF6rNXm8QmokO+0LXDfTbaIp8qv8P3Knt6duz3khrKlazXqxEo17Ya2aeQbEsx6RUCwQ
 wscPNMzK9pkEGPDgNQ9py7PJLPvJPeQL3zoC2IVjg6AzVA7rXElcG2Xx5Gookq/xVCDsALMpJzz
 9IMeCqf7PKrPZdiGqZHzRvUSKRygIu1qsye+2df9MuoXHOyqGjhBmd07rwFIwJqpv+3acj/P8OW
 VD0IqxdI4hBeFDJ0VkM/MjpPuASG4HpfGnRT3JeBdB/pwNy5MieH4glii7mId3K6x6Vi21p0C5b
 /v8MOyS0q4mMI9Q7xegDsXEbsT6XFnuAUjCh46/m1K8CJC7tkU+sOK3cxf45Q/gNXqZE9M/eI0s
 aSr+60EXm4DCkZOSviyAlriTTX9pyIsMtgfszEZSr1apBS/9CtaKxEga/6BymNpg0R9GrQcV+cr
 Y6OAYmLv/0D6gQgCNsDT5FsYVTDgEWtdJO+Wzj+DaWNQrYkCJi4pCbuNPcZUyRLh3zi8Iy9QdF/
 VliR5WqEUcBfn2jXXHt/wB8o/Cy8Js3tto7rrqt1xbLQVWahoZldSxGX2mwW/X6HXDxEKDKEZsD
 1OQRQanwrF/LtjYejOYPKVDs18QWeMIJw0y5m+SXUuCs87BQxBQX3VtKi7KIV5CcP/DRxk1SDwk
 3fvUDg4EbNY3P6w==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The TI bq27411 fuel gauge driver expects both
charge-full-design-microamp-hours and energy-full-design-microwatt-hours
on the monitored simple-battery node, warning on boot when design energy
is missing and otherwise reprogramming the RAM-backed data memory
(Class 82 Block 0) and soft-resetting the gauge whenever DT values
differ from the chip's factory OTP configuration.

Dumping BQ27411 Data Memory Class 82 Block 0 (DeviceType 0x0421,
CHEM_ID 0x3859) over I2C on both devices shows the factory-calibrated
OTP values:
- OnePlus 6 (enchilada):  3240 mAh, 12474 mWh (3.85 V), 3200 mV terminate
- OnePlus 6T (fajita):    3640 mAh, 14014 mWh (3.85 V), 3200 mV terminate

Add energy-full-design-microwatt-hours and align
charge-full-design-microamp-hours and voltage-min-design-microvolt with
the fuel gauge's factory OTP values so bq27xxx_battery_settings()
validates cleanly without warning or overwriting the gauge RAM.

Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-oneplus-enchilada.dts | 5 +++--
 arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts    | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-enchilada.dts b/arch/arm64/boot/dts/qcom/sdm845-oneplus-enchilada.dts
index 276217f7216b5..31f06267e914d 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-enchilada.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-enchilada.dts
@@ -11,18 +11,19 @@
 / {
 	model = "OnePlus 6";
 	compatible = "oneplus,enchilada", "qcom,sdm845";
 	qcom,board-id = <8 0 17819 22>;
 
 	battery: battery {
 		compatible = "simple-battery";
 
-		charge-full-design-microamp-hours = <3300000>;
-		voltage-min-design-microvolt = <3400000>;
+		charge-full-design-microamp-hours = <3240000>;
+		energy-full-design-microwatt-hours = <12474000>;
+		voltage-min-design-microvolt = <3200000>;
 		voltage-max-design-microvolt = <4400000>;
 
 		/*
 		 * Typical designs have multiple charger ICs which can handle more
 		 * current but the OnePlus 6/T do not, hence the lower limit. This
 		 * does not apply when using the Dash Charger, however this is not
 		 * yet supported.
 		 */
diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts b/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
index e9d1a1c6ac596..c586ea838b42d 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
@@ -10,18 +10,19 @@
 / {
 	model = "OnePlus 6T";
 	compatible = "oneplus,fajita", "qcom,sdm845";
 	qcom,board-id = <8 0 18801 41>;
 
 	battery: battery {
 		compatible = "simple-battery";
 
-		charge-full-design-microamp-hours = <3700000>;
-		voltage-min-design-microvolt = <3400000>;
+		charge-full-design-microamp-hours = <3640000>;
+		energy-full-design-microwatt-hours = <14014000>;
+		voltage-min-design-microvolt = <3200000>;
 		voltage-max-design-microvolt = <4400000>;
 
 		/*
 		 * Typical designs have multiple charger ICs which can handle more
 		 * current but the OnePlus 6/T do not, hence the lower limit. This
 		 * does not apply when using the Dash Charger, however this is not
 		 * yet supported.
 		 */

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-oneplus-battery-energy-cee4907d6a6f

Best regards,
--  
David Heidelberg <david@ixit.cz>


