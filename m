Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840154;
	b=S4yHSiZbxN3THyOwKxXBkfnEA2tDPmvXG4qMS5G1Qo1rGBQpQ/UofHHB7HQrxOcW8rvD
	 COtjm+y+JHWjl4NSwq3lKm3+r8ZPf0oGb058FdRKvGnVUz1hhhQn9ZFxArEvnZ53+wY2X
	 n+kFasokc9IEL31c/caisjWkoLGtfNLFv21WXaUoH8QTd7c0QyNbybLOILHAjg7fF6Ye/
	 8gMx4cDeFhOD6J2PgJim/XZSEMz6lcVc/T+yzVwl6qLvZEW14UH2+EWgVssez/pXQoMNX
	 HyBTitCierkQUUv8oV9r2jp8cZphTcUn+hcKfVQSNbuQBxOI/3Y5Q3e3SDfvSsVJfQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I9bTjJFwMuP8AIKtD8pW9IWGnB52THVG+b/LPMkoOrw=;
	b=0BWOtfdSIzNp9HAC23ZmZjuZogDNCBxEQULhZ7Sr4+eB8XXVc+LMvndO4W+Zi8vsw5Ry
	 H8kMcKQy/Bvfzx9qMAgEAXe87cRrep+/xrwT4z9DFGu8MfevtavJRA66U2ouFEMnzrY7A
	 7wgjBNFn1kEjEq4mdazSGi+3vQL9NcJn+ar0ZyFtxG92fHy8QJ3FUazZM6brBadKvlMtA
	 0mgnU7sQXx3bt2RJvFKHJDxGHcwU+KwppWPlaJNxkoxuWoPXEB2kDPVK3kIS8QNsWvCxu
	 3zi7+3bRDebigmL5wBSn7E7u72GzV6DCB5mzJ+vEwwrx3sLCQ+c7fWvHdww6e7DP4Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvBeLPfI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D44606A31D;
	Wed,  9 Dec 2026 18:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvBeLPfI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796840154;
	b=bFraOZ39LhBUjbm1EW/vDl+pDdGllsNGQ8S1supzHVef3iwWEUE184WriFG0VzjaKRjg
	 jGBqpjk6wgdITylfjymHhsCM6vW3ovloaXTiNf6lfHZS8JxY8PK2594dGhqPv1UiDgJT0
	 PYFOAFOWsJ169IPRUz0qddPevHXV0dG6ylOKPGPrSTXNVkMUUCwoVFnVMffZoiQBaLkrZ
	 ELKV1gpB5FcwXGkTUWP+oDHCpd41ZghGAJx9dwLKaUbbsQSHqeyGIncutLq200A86M0/r
	 u9X0XAoNmstgdwUHjwAs+xg9O2q98ZjMlvJVbKppHZI+9q+iq8a7nwLC6U00ZJAEs2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I9bTjJFwMuP8AIKtD8pW9IWGnB52THVG+b/LPMkoOrw=;
	b=BMz87xI+gKlqZhZqOmSH4UwcumGrGaAe5YVvgz7f7H6aT+VRjmiWlbkcOmLY225QECMc
	 T/uZzX7jy/KZg74jDflvSX9dmxXMOYf92rOWiHcBWeInbzUHWcZ5V85KWvYYfVnb+jPFb
	 8sBqFs6WEkbfTaW6HHGQs3Ua1hfsNk3oGeJKO3nkF8Gp5XXCXVBF24oETvoGmZtZpwRxw
	 54gSTDhx9TMUighdgWB6vejl+7HKMuDoQ/WdozIGaoFHA9tfofktbbbPl99tkitO53euo
	 /mfNh2G48J+vYV3meLQXmLVn4OVYfM/9myaORtB9LwDanCEQ7xGAcudqRk8jAM/VMDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EBF71F00936;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840153;
	bh=I9bTjJFwMuP8AIKtD8pW9IWGnB52THVG+b/LPMkoOrw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KvBeLPfIjJK02S7kujyIRYijOeErh4NweIeAatasvICdd/1NUq9pCkpwTZdoffKjH
	 ZRCYEfpDEJap1YpCXrPvEQWS1UCpa//Vg88x+gdbuxtTfPKI3UurcLUpspLPXe0aDL
	 J8kXO7jl3qWmg/Gs4F62f931YrG/c4r0UIlZI2v/rcSTP1IcgQz9WRpNcLvAQtRw6S
	 pV7W1DEcUWOwEAHRBrAaW444rq3F9qg6KWz61UW8G9SL1+uQzPBTEikeJVcvviLKrh
	 MeiFRdLQDHkOVU54Id6Fjez25rodHVPWKIjBa4EPAnVPZX9CP6ip43lUsu27wOLF8s
	 y5geS0uwqJkfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F24151AD0;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 19:15:46 +0100
Subject: [PATCH 1/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 overlapping AOP image region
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
Message-Id: <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796840151; l=1119;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=a9QQsKQco/CBwv5QfLrcdBbBjeuv6jO1zxqDL6SnhjQ=;
 b=MMv7MTuPsdYG6wm9hpZ93QKHjcEojqkOjD3MB9eBzc0dri/6hXafmdhswl+mmlSUK2IYpwjKh
 8QVkmuYL0GEAnx7Sb7wS8JtLUSNda9ch4NDo1Ftcxr5Y+m2jPdHabct
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

The AOP image carveout at 0x81c00000 lies inside the xbl-dt-log-merged
region (0x81a00000-0x81c60000) that sm8550.dtsi already reserves, and
the kernel reports "OF: reserved mem: OVERLAP DETECTED!" at every boot.
Drop the duplicate; the memory stays reserved.

Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 29260a2145d7..52aca77b494a 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -107,11 +107,6 @@ xbl_ramdump_mem: xbl-ramdump-region@81200000 {
 			no-map;
 		};
 
-		aop_image_mem: aop-image-region@81c00000 {
-			reg = <0x0 0x81c00000 0x0 0x60000>;
-			no-map;
-		};
-
 		dump_display_mem: dump-display-region@a4a80000 {
 			reg = <0x0 0xa4a80000 0x0 0x800>;
 			no-map;

-- 
2.56.1


