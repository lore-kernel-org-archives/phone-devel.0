Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355007;
	b=Z4FJjyaaXjjK+T1qN5d9Qh52LlDpcrQh7O29dE9m/oHPaoSmB1SNpcRVKRpwn+BaPd0M
	 rSvzQfcRn6cJuBSEC6ZKSPejxUK1CabFOLMmNmPJcu+nGkBBL00NGDcQc34gaz6/3P3ao
	 gdsmDoLF+7FX8nu7gQed04IF2/9ka4FDBB5HGilwsbRoNpxvOu40wljU7AnSZBPsKd7Lb
	 nsyiqcZta8IFpXOKFidmSMMGqhfA2AbyXIngfBMU9dUeJOpwU8mKddxMUGJJ6E1G5FLmw
	 WORRVJg/6OOv2P4DpFfuM2T+sYt2Ou6MIjeXRFFWrSCjed1d1BtopGzHaRJylV0qppQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355007;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=diQSC/HTICgdtVNX2EGdnDm/+v3Zi39pQGmPn5pxzt4=;
	b=cKyBnSP+xB5w+c4aKTirOBYyTuRWDmzJAtEke4r6tWk4151/T12FVoZWEUFi05XVANMW
	 YMQ/mu6ho2+CHOdWZpZjMWpK1HpcAEDqW6an5riRRnl3zaTd6EcM60zBm/sd9YvorOafq
	 VMV93rzSYg9e2HqZJtPOEYxYtGOsYUt020Y51/exWxjbH2AZT2tQoPXUvQ1bDNCs7mmlu
	 RTHofs14pZkFvaNnvSqDIJ18Ff3uboo0imj5mds/om7ksWyKk8uWigfMETLZG36tHqGEL
	 08wRuIw8nCtLmUXDFSXiy8bRdwmxkN4bBL0whOHKNEBgb8gRzsv4t3FlkGRDCItsSzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSOlIADj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3201606A337;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSOlIADj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355007;
	b=l2QU4BD/xXYfuaWr8gSjfDTByf7H9n7QH2PUpFsRN81o9ru6wbRikHbWC6IxgL00q9st
	 mLMHTfxc9fZxX7LsCCtVGMgbtZyMbCXjmGloXb6y0jJYJlQ0ch9pWlUiSy838AJkExXkR
	 mFn79tm+JmLIAPb4T9gPdoXc4SRyhpNFBGYEBydHwIrDP76sj8+FvL5PciD95pDCgz/u4
	 Gaizt+OI8bPXOYWexR6Vo76wCq1M5+N8S+0laB8pl++PMIN0HWRGJ89TXNq6baSbbw2xN
	 N8s0ObpTPt6ELTQC7yBS0ZxH26LiNez7YZ1LicA+aZQDxpwtFmNzGycOKLXObAYSCtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355007;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=diQSC/HTICgdtVNX2EGdnDm/+v3Zi39pQGmPn5pxzt4=;
	b=EqAnslIFz2l/jqtt2XKmIdz71k5GUaxajiebFBt55wAqNlmimqJMUS3XQbYrj6kfag/h
	 UkqUawNvh7ZnkuN7y4J69rV0gdsfPou7g+RJxPHW6oPY5XBuTcD5yeTNbz+kHVitM6KWG
	 Uzst9cALezwYPDGQUK6ofxKNuPeNRn65n/ZswirguKmmge+Q5DfpNCsGMW2KP+hIZ8xA7
	 F1EDY/RGW4gB2YNXlzhMg38l0is33U+xQtBpVp2POHEr/DjwRW1QZtKtC/IhUO3YeUsci
	 AlZjk8zJrsD+IfULFjhihWBloj885Jmd45sLVH/eK1nALCoO9OK9Cv5f+gxUw7S9sVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22A051F01564;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355007;
	bh=diQSC/HTICgdtVNX2EGdnDm/+v3Zi39pQGmPn5pxzt4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OSOlIADj3evaO7u+9EiaEZF3u0aPDdNSJNhznbsb3s0CBeNy0Vene8rxhQ9R0sJZz
	 WqsAm1Vkb/wAcLovc+BdGdUUPn70EuP7WWewJniCa9vugDYpTd+YPBiBX1/3mI2DLd
	 MCUfrzB4MU7zunNGCAnEYbCLHzYC6F80T6L46P8MdDe3ZGpcZY4ghiguS72ZXHimVS
	 SJe/bzK4+7j3vtwTUNgNGuD37gwkiVEeUrbBUrrqfmuW0JzsDpqkxJu1Rv+EhD+Tfp
	 BHNZyVEXKGpuy6634lS/V4NzySWsMX7MjLUi8E86RD9TWzBV7rwU+NZVDEKg+EyS1l
	 fqmvy12NV+WvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A25E954296;
	Tue, 15 Dec 2026 17:16:46 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 18:16:01 +0100
Subject: [PATCH v2 2/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the
 PM8550VS PMICs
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
Message-Id: <20261215-upstream-ishtar-dts-fixes-v2-2-a5883c2ebbc4@gmail.com>
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355004; l=1340;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=SbetBIfZFHL2RhakWTgjGYHcnxZ7JXsJmDIngbqtw/g=;
 b=7Y0dBsbNMHFcI05PyxF9kj0EMEpUKk/nJhnuxVmhBLH1GxU03MwKrMJq3aKNraWMlKrVGoUAQ
 KiYXC4IJA5QAkmaOyYmuxirNbW8K/t9clcAT4VqSWw6lwo4Tfwr20JU
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

The board has the four PM8550VS PMICs (C, D, E and G) whose RPMh
regulators it already describes, but their SPMI nodes stay disabled as
in pm8550vs.dtsi, so their temperature alarms and the thermal zones
that use them are not registered. Enable them, as the QRD does.

With this the temp-alarm devices on SPMI PMICs 2, 3, 4 and 6 probe and
the pm8550vs-{c,d,e,g}-thermal zones report their temperature.

Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 52aca77b494a..700fec8ae629 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -679,6 +679,22 @@ &pm8550b_eusb2_repeater {
 	vdd3-supply = <&vreg_l5b_3p1>;
 };
 
+&pm8550vs_c {
+	status = "okay";
+};
+
+&pm8550vs_d {
+	status = "okay";
+};
+
+&pm8550vs_e {
+	status = "okay";
+};
+
+&pm8550vs_g {
+	status = "okay";
+};
+
 &pmk8550_gpios {
 	pmk8550_sleep_clk: sleep-clk-state {
 		pins = "gpio3";

-- 
2.56.1


