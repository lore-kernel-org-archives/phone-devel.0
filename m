Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355008;
	b=gLS2pkJE+DeEXiBovf0QChILib+TI3mWLCZzVxKtcuxoK64VfiCXet5hZHZUC2u6OwUO
	 B6Ouo8b2DEsfHhWRL4mp7y7CxIVUhRq8kSggDqFS4LTRObJiYj+Q5ljx/WhJ8DLM3/IUY
	 vhGzlRL7KITvHyTlyaDdItu75QUlXTqu3PKx7Qqkk7n4wyAlDdeVcZjyYeaK56pOQAJ/f
	 Vlpr0wTo8UmnGkTyv2nGjwDq4ljvv4RqhjvCVzLfeP/u2sFEBVmHvBDdETZcgrTTeC7dx
	 EHH0OK2Eb1CnlLWE+d6vkNaHB9D78Iyqm8oiWomRZ4PHl7x5AGDNwwKdEAG/nDeMeKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fppLh2dH8+f5jbBi2HKcuD3WMTZevsgmvzArW9TN72M=;
	b=rmzpAqciJyW6VRi7DbGVTdZRGDSYTqx/8uKXw1BW0V234+Ee/d9P7S2lnLmy2CYGEy7A
	 jWTaqHIrP5XoGu5JtsLjCabl0N/vWYF5vzZWpdVRIx5ch5ulRIaq+bg/P4mx0RApCTD8f
	 L8vw4EJFATq89bwfHxePEBCGCnetC+jDoP6ok7oCSzUurNdOs14mnVBTKko1ZSE9rSy07
	 Vq044VkEBxJSxybGYwS3Ot+F/44YFLqDzSloGhjCpYL2nC+MFPaHUvNFujfAwjSeXgBKp
	 VQj1Xj01/d7y63J00jgtj33FBTj+enJD/y6zut8TV8D5p5pqmYRvEU61L57Z59KB3uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6xZCUbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB48606A682;
	Tue, 15 Dec 2026 17:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6xZCUbz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355007;
	b=wqZtjlqgg/LO3DA9QmTHpWiViDrbi6FJRBerofMDLUGWuqWYzKExk3SgBsBXRz6NlJtw
	 umZ5qolQyo+yhmAH2Su8jLnlXxXju2A/F/e6uei37h98UrWxaui9P7PmTUSsfHv4r3InP
	 R+AacXB0qOjPWsJO2Fa6tOhq2ovsTaZz8JLx+6Sq2THMwj3/oktvLEja55AI/8cokqJ3g
	 QrwTVwCTHJsS4od4vVmcaA91XzzN+eR+E/bascOLPuBaiwr9/VIqSNQJ6UMmEpLE1vPTY
	 IFqZg7mH+2bgcdNSB8BocOY0pGpmVgflFaYT+7J/Wyjyjnk6pzr4yFPfYv47z1ak6xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355007;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fppLh2dH8+f5jbBi2HKcuD3WMTZevsgmvzArW9TN72M=;
	b=DYpcDtnL4bxOL0OWvB3S50hHL8lnTcJHi+suy+D+BXCrTBJeoEu1N+b2iVPkSmLWbjR/
	 XOMKadtkjLDw1jLo9U1FYPhsxSQ/fkGd37oDfHqq+jOGRizAkM6ttSJj4xm04YHFYRo6o
	 +FmJvpXVVzZGYFFZEw9vyJ6qI0DY8z31gtTncSWB1+myGIBcFa2fCVboVhLyTftIGeiG9
	 b3F+lMuUc3rn1dVpuhLm65iifdAT7K+HRDNmXxCM+JUpYpwvXDYGFwRUrj5FrsEkh2NDR
	 8n25rkNI3StxBaT83jpGNI2O0p2f4fkgZMaE2/ERENl2QGMiOE9ePD0QH/ObtWiRvJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54B191F01565;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355007;
	bh=fppLh2dH8+f5jbBi2HKcuD3WMTZevsgmvzArW9TN72M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N6xZCUbzJ5hrfs/YZ1/HQnz0El0FaUQvXr8EQy6R4pRGMy+XKU0KSXp2CUDX733yy
	 sid7DkWDJk3l8v/9K0ct0qR9/9AndniW8CZGxcPkdOxujPxrAcQmQTQhDdVFQ3jLVq
	 WkFOpiT7evoYAxznefxhTV04NWWYOnEWuy+GpvrnduPIu7npkZW3dkFeoNn2PdZLEb
	 rlo9h84SMUMS61BHAR4z5MX+gZQqbwFkJFHEyBCTW8QxrDbMKsYxg7MQgB2tLANRzN
	 jlfSBXfvL2FqZ4BpMz7f8rZS//C43tJA/DVtfmb8FOEXlHrRWq0inTmu3BkTuvNCC3
	 vkRXrW31FAk8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D65DB5429A;
	Tue, 15 Dec 2026 17:16:46 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 18:16:02 +0100
Subject: [PATCH v2 3/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply
 PM8010 LDO6 from BOB1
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
Message-Id: <20261215-upstream-ishtar-dts-fixes-v2-3-a5883c2ebbc4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355004; l=1138;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=INCd0g+jQiooe7PozOA9SKieehM5kLpEiLIjA5Sqf1I=;
 b=8AD35RQzhdKq9KRhxmfQFFVKB8avrZcsr4jjfg6yOrJbTjVCzgUIKt60v327AuV8oCFM63nNt
 nX0/IC+PtwECn/RuAPPNOLqYuA6uX+lwRp3fM42gK7kLWI2G+BY8Ie6
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

LDO6 of the PM8010 at "m" is a PLDO that this board runs at 3.2 V, but
its vdd-l6 input points at vreg_s6g_1p8, a 1.8 V rail that cannot feed
it. The other SM8550 boards take the input of a PM8010 LDO6 at 3.2 V
from BOB1 (and of one at 1.8 V from S6G). Do the same.

Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 700fec8ae629..79b438b40e87 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -534,7 +534,7 @@ regulators-6 {
 		vdd-l1-l2-supply = <&vreg_s4g_1p3>;
 		vdd-l3-l4-supply = <&vreg_bob2>;
 		vdd-l5-supply = <&vreg_s6g_1p8>;
-		vdd-l6-supply = <&vreg_s6g_1p8>;
+		vdd-l6-supply = <&vreg_bob1>;
 		vdd-l7-supply = <&vreg_bob1>;
 
 		vreg_l1m_1p056: ldo1 {

-- 
2.56.1


