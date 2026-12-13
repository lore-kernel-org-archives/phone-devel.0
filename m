Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797168223;
	b=ynimAhnvn6OSuTlPTKXZOtcJyrTc4xS3kF/+lwKGQGL3kmYz3zCHjV1vN43OhtAh7Hko
	 m7M/NsiwUrH/hMH+SNqVeTFeCI3zQDtYnLkNrXrUE86jLVUBabOhtEXPVrAO7DKOCes6Z
	 gFZLzfv3HykjzYyhcYOS3wHhHQKvbFnVbuHZiZ2Do/PCqxQt9phfE3QngDnzpBc2f/iWs
	 PkgfWXgOU4e201Kx0gfUeNGGcvNKt+3wzPYlWYUzEu7lKNf28N27TckHKd0Bnw1nCEAzn
	 SOaBcE8n0AVYo+6gukUiC1SgOGqJf6tGQWjZ906L9e356hWWZFqOP9Yt3LuzhGeRuqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168223;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ouFxr4OvHvPmasA0LcaqvKHq2aVQwXyWPi2ugVeEWuI=;
	b=UGYfXPJFg/Qx1GVpIUXhlGuK4dPrGiBK+MXqtDoTQWI/6DeQTG+8gsj0wA8SiAXi8f/h
	 Auqa3KUen9M5wn6VDIE9FP3BvvlO7CvMaA6DAqtRPiTdttORk4sYhFoI0eROq3QNGdJmf
	 dJzr0vl/k8uoxSKbXpFVXNm84xcM4r4nPcwAyUcnFvXiT6T8PTH/nJZoFG+EdG0IuXuUJ
	 PbqPet16+z2fty7Cbnl2LNbwtnnNbiEgdnyGJx0/doVpQjiEkddXJJRm6gJtQ6kUxF8yw
	 XVjLVJQnq2A2WFIpbWyJFyNoyWtn3SnKUJB2eAjO0MZlkOoMJRHcp7S1neCPEvm+wQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVs0VrRG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09588606A680;
	Sun, 13 Dec 2026 13:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVs0VrRG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797168222;
	b=2NhfRdpfsE9mR0m9qbwMSOe2scumJzQLRS2umg9wxeNcg5xXkfmn6N6yrHfliQ1Z3YKa
	 OfO2c5nc3ZLvG5erK1v/QEF0uoby+ESBO5eNPg+USX7gwj12AZmP8Ksey58p0cLebV3wz
	 PA8hZlvBLSsxDdhAeHbBq/TRaMCzf24Xr0qT0M0sbZmDrKGLMAlFoWkWgsb+HPxAVdGwk
	 ODk+ENf40HhnqjjWoR9saSCS//44b13I4pp3+WplDQI/ncZyfB0AVfXOs0Q09gqhtBE8a
	 WQQgqDZuso3yBQILG9c5D8YIcZrH/g1tqylCeqxOpIuOslpwjw0Kmraks7NBQXvFznA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797168222;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ouFxr4OvHvPmasA0LcaqvKHq2aVQwXyWPi2ugVeEWuI=;
	b=xQCu54xMU7WemLOqoLG4/bRgWab1pecpCkuM5PA9AW8EQymOoGLF+1+oWrGZsHPpz5lz
	 CBzlrdw2BS2ToVYQPbmU9TojqyreBTeR30k927TTQuXH5L6IuYL0tUvlK7ZgUlGNcKHmW
	 cytRhqaH2Vf3Ig5tt9T+gL01v/HxLoMC5Bote9JfUBeDE8vRM8ahTus3h9F4xoVnspfPC
	 7wL5KpBdcklKL9napDh5y0C1W6P6FVbfwNInOdHF3M9ItYyVc+kxrGy0vuMUJaETQYUWy
	 j0mAShNwaQzm34DY2XTwvKbE+N/PAbrpQHniHiOTbQOjXE9/7Air4PB+BlBnQOO+XEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 255C21F01565;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168222;
	bh=ouFxr4OvHvPmasA0LcaqvKHq2aVQwXyWPi2ugVeEWuI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fVs0VrRG6AdOipaH8McxgtSkV2fTJU5MiDhX4fonjtRQtJ7qhVo/t+65xoMyh5eWs
	 R+qXEvjdxZaSpT7hzyiHULj2bWQ7o3Kqm7dTGyNbqONaiSvhbrA7fwM08Kc+o1THsR
	 8UiP0AJgaVc5DbKHiFCh0XyRK/XW7Ob+xH0LY0PUX+1Ydt4Oj/+sPC99cYIt0+FTle
	 o4bsgzeE0ZrxKxFthnM29zA/bipwJ7SWa7i/nxousYLHt6T4nPgwEvhEApVhkD2y2g
	 ko7YtyxkKOGuT/ojrss1CXGx3GZl0vRUBByuR7Resr75rvjePr+biY82rLGl04MsTd
	 iwV23ienbuyww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A675A534C7;
	Sun, 13 Dec 2026 13:23:41 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 14:23:37 +0100
Subject: [PATCH v2 2/3] arm64: defconfig: Add modules for Qualcomm charger
 and RRADC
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
Message-Id: <20261213-oneplus-link-bq-fg-v2-2-971328fc8f8e@ixit.cz>
References: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
In-Reply-To: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1509; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=E4uNNxuPydurm3gtMFlUXRqsapLuU2XxJIMKf5PLiFw=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHpxcf7hLkowigHdUCTAZXXyCevik6Biew0xAf
 c3rbYECOwCJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax6cXAAKCRBgAj/E00kg
 cracD/4k00ghH/F/IKQ6kNbAkaM15x6tmuudg5SP4B6H3U6UJAmytGQvok04kuP4kQVL1byIpuH
 Lip9LwKZiq3KZQHWXCFjoTLy1wzSATpTxcjBir2j95rMvYZiIkRWcvlrJlyTcUSoV6BMyYdAHsV
 /UImsgA7ln5xBJ/3hfZvcpgKy9p1ARMBqS826HOnSx3+wSif/w9DTvn4MIr8Zw3y7RkEQh+VWGb
 3tRiJBJKMsHS5wGJGi3azcZzHJoCQyASi1SzROOFjqgo98Uw37mp+W/7xW65IJamWBXWF/xHHIr
 FNIh/95bEIgUOtk1DDyCNcIDCPHP2SMvqcflJe77bQzo5tQrSFmGs781AxtSGhCB1zTSgQVXDom
 3/CkdxDKCQ7qE0dFd4KtwRQEKIDYt7R53onSHDIzMADq/LM1FKrk8KgWhU8f7QbPtP8w5w//aeN
 rjdkTHPrr1r4TzTuOhKIVHNjAUawYCGWQU5Gjh8iYrdUz96FYmtKAgTVUC7S6ewIx1orGRLLZly
 GlxLYbbQZX2u8DIQXMnYmpMwPrMfKE+isJVhZun8rmD0h/krglWAsYeIJkVRXKwY33cxQceM3Ke
 cAk1jKondScABDfdEqMI5roy1wI8WRggtkh8B8inKp9raQF7M2DnWauFTwohuTXjslYqkTcBDN3
 FfBI2PJsC3Crekg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The charger will become dependency as bq27xxx will gain link to the
charger for OnePlus 6 / 6T.

RRADC is a dependency for a SMB2 IO channels.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 0807f3df3d4d2..8710f49d6696d 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -762,16 +762,17 @@ CONFIG_NVMEM_REBOOT_MODE=m
 CONFIG_BATTERY_QCOM_BATTMGR=m
 CONFIG_BATTERY_SBS=m
 CONFIG_BATTERY_BQ27XXX=m
 CONFIG_BATTERY_MAX17042=m
 CONFIG_CHARGER_MT6360=m
 CONFIG_CHARGER_BQ25890=m
 CONFIG_CHARGER_BQ25980=m
 CONFIG_CHARGER_RK817=m
+CONFIG_CHARGER_QCOM_SMB2=m
 CONFIG_SENSORS_ARM_SCMI=y
 CONFIG_SENSORS_ARM_SCPI=y
 CONFIG_SENSORS_GPIO_FAN=m
 CONFIG_SENSORS_JC42=m
 CONFIG_SENSORS_MACSMC_HWMON=m
 CONFIG_SENSORS_MR75203=m
 CONFIG_SENSORS_LM75=m
 CONFIG_SENSORS_LM90=m
@@ -808,16 +809,17 @@ CONFIG_RZG2L_THERMAL=y
 CONFIG_RZG3E_THERMAL=y
 CONFIG_RZG3S_THERMAL=m
 CONFIG_TEGRA_SOCTHERM=m
 CONFIG_TEGRA_BPMP_THERMAL=m
 CONFIG_GENERIC_ADC_THERMAL=m
 CONFIG_QCOM_TSENS=y
 CONFIG_QCOM_SPMI_ADC_TM5=m
 CONFIG_QCOM_SPMI_ADC_TM5_GEN3=m
+CONFIG_QCOM_SPMI_RRADC=m
 CONFIG_QCOM_SPMI_TEMP_ALARM=m
 CONFIG_QCOM_LMH=m
 CONFIG_UNIPHIER_THERMAL=y
 CONFIG_KHADAS_MCU_FAN_THERMAL=m
 CONFIG_WATCHDOG=y
 CONFIG_XILINX_WATCHDOG=m
 CONFIG_XILINX_WINDOW_WATCHDOG=m
 CONFIG_SL28CPLD_WATCHDOG=m

-- 
2.55.0


