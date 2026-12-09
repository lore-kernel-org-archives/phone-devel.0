Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840154;
	b=qs0FcYO1tPyp4Avo0osOviHl79/Gh4afcMozSVxYq84C3Ud2oYkGwPcrVjvAnR8Xh942
	 xZFg/+/4RHZuhSuRYBGBaXPVQFx47Ded0krvyZAz9vIkjUS07JBRp37PvuenqzpqHtAh4
	 O0wwPdxsKJ9j+/Nj2I+CN3p6H40ajn3UDPYjW8rFjOwb8ntK2TyYN7Z9YiPDjGZraaiU3
	 KQGSJKGyah4tcaljOehBwyZcJvNu7y552H523IFA1tNa9d8CzY+uRe19FR7btIJ48kQzT
	 tT8B7dDjEA1PmDWyPjTFIuC4pZtMfp8mH+XUDdkcGlheH0oV6g+cwUjJcRmYohd9cdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RgeTUB0WwkybaVkDYCWhzAbjJBtXY5iYiHbfVJKo7os=;
	b=vygDVmL5dggx8/4xInE9k4r+z72rkbjKxeFKcnGsOvcq2IffLr2i3/WE3T0wh5EWaBoC
	 dgeFP7Ad/F/RIHoSqlnNVY21sXfRvQl5ILo9KF7EQVZgT3Gxv+/aDFyjQWWKjE+TjF6ea
	 MYViLFsEOmRx9L4zqegk5IRGAUuCbssl2PE5dcnfLEg9rK4A52B5ipkUYjL43avkIbrU3
	 F6/ydv2X32o7YSABF5q9AaLfYm9DiGzkZfP5yYEK+d/4OFdU1dInfDOMkY3cWJVQiR188
	 B+BYtDWPv4pFkz4FY6lS3oHpYGVFb5Vvb9wIbeMRLjF9KC+GxBPUFhSL3viQuhfDZOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg2PVM2g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91EF606A691;
	Wed,  9 Dec 2026 18:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg2PVM2g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796840154;
	b=xBUNAeXTz3xDccYx6rgtpc7qf8reQO8eGUHsHW+EBunYFVkgpXzotwnBLImkKrtKwMtR
	 S4SR4ZIDme9+fZ/HA59sk7eO3FwHFwAwAqizMiU2yJIFtmsfA+MfOnYCi6seJzy9Yw7ot
	 cewr2YY9nFaGploK51wLoSh5v8s2VQmjdvUiLzG4jqE2Dw0KDSXg5Kc9Ire8wJQHjRAR+
	 2dwDW7Soa8IX7h+7/XePwY9q0RulbeSdsnQJs2StHU0DRKbtye97wrKr03ufGT9WxS69X
	 9kgSg4BUvruPIL1kSJqY4WfIQO2LaxOJsaOfICnHhlW3vbuduKAIuCBvl1yJGUGBMEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RgeTUB0WwkybaVkDYCWhzAbjJBtXY5iYiHbfVJKo7os=;
	b=pJ4jbF7jfwxFpgNbIoQM3qHyheAqWsze9HbSg+Xre7qxXNEqVVsYOXyDhJ8uRFkqzsM0
	 KAR26QlN63Whngu8uXu5hlJspgIoMSprNrh67YJD3QFBCK/0QGHrDoZLZIibhO1MnKx4M
	 IG4IJ0HFkLJnUSFBUHIDwgxEFx5RA29oU29l2w9L7zrwrf5aYtEG9AVkpSmq1yqec2PQG
	 4sgACn0OtK94OXWNkyTT/05RQtbMkgBED+slOHpriiLl6iKA3Pk/70499u5pyBVUFBO4H
	 fdgIvG9sS/CWToWNHz3JIO5+TXBGrFBqgM2ZWHB0reAsDqmLjMUXWDxxMa5cB533xYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13DAB1F00A06;
	Wed,  9 Dec 2026 18:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840154;
	bh=RgeTUB0WwkybaVkDYCWhzAbjJBtXY5iYiHbfVJKo7os=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eg2PVM2gm+fbMluHi0I1nTMYcqeHCoe6Wj1C2/THWtz89Pb+WndnJZEBxVBiuM+xV
	 ce+VHMs5WdmCKABiDUU5ZN6uV+JSMqOpfg6qct+3TpzvzQgtvC2Q4KYPkEdG0tVFU2
	 8iEWy34530MkZmL/evKztGSc3QfUPSpBJaISRQpxTkO0o0n4SptDbrD/YQWSfkFNMO
	 lCbsDKiZVr9iYS0Jc1aRF+ZBGzbKHZXYyMBeSSTEV0kZRV0pQndFLq2U9XOhSdT02B
	 lV5oacgcEPImxp1tvo9a8lysES4dUZk6t+gDm9tF3dIXRFq1zVl6An0VzjDTWAupUX
	 FrkzkFqL8W5EA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9342A51AE6;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 19:15:49 +0100
Subject: [PATCH 4/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the
 sleep clock frequency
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
Message-Id: <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796840151; l=899;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=UFVaLxYUGrRj8bKaGvQkxD3FI+2Ib5s1XdtEINXxREA=;
 b=pHg2n/JnobuJPvDjG/YEiqjFa2/pZlEkMjF6J3Www/CoXZL+6TJgQSbyOY53zbKDHanF5wsiD
 7Csc1xeo2rxBaGhnvZkLMPi70uvTEXNPXqt1nY9UsZ3qJp7958vb8xX
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

The sleep clock on SM8550 runs at 32.764 kHz, as corrected for the
other SM8550 boards in commit e59334a088c3 ("arm64: dts: qcom: sm8550:
correct sleep clock frequency"). Use the same value here.

Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 79b438b40e87..7c9d80a39be8 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -728,7 +728,7 @@ &remoteproc_adsp {
 };
 
 &sleep_clk {
-	clock-frequency = <32000>;
+	clock-frequency = <32764>;
 };
 
 &tlmm {

-- 
2.56.1


