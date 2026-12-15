Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355008;
	b=d4vICgz2KE0zeFfXMrEP4aCBGlbRWtEuKz6+/rsFCGEI5iXcuKqWCEZ3yhQzaR3JAw22
	 N7gr7MwWZoZL3sYbtozcOYdFlk+LpBmi13F1y6NOsI7G/o9ks++k/N4lfyd0VlDsmqBE/
	 UY+SPoR72wGMzKqy5h+q0weAG4wr7czLz24lmuuPkkPrQaDG7JyOF4eqM/hFuldCtu0es
	 dfDHBxdygbm/2BYy91CxVI50Dxj8NuMBZoJkbztlbNKNiz4rQj7wtE4dnm/mmu8FqJoDp
	 GkWJzY858bl7tqhay8W4NIXksuWcf4/cMvzc2BIEfSw1jfQSedIi9ZonrNnQIthf1xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iygYQT56btGdpFP1+IcEF+OJ+vG8hsvLt5Z2i4Kj0f0=;
	b=kDeORo7gI9wokZ5xICijGLR19SSeNhchr+S38QMy9XXJQeA4c8xqfBWcG+RPLAbdbEHr
	 Vvl+BvxYckfFtaY0FINYmB8LAyvT/qGtVHHRAxvm+NWNiJDIp4LvKpKs1MNmSc1MaQ5UN
	 tXYhNRdMga4jLOk4zzCStNHTLnO7QVYIruUvnS3ff+DkrNUtw3WpCMnyGvV1xmwgO15Ze
	 fX7O9aqf41z5A2UBFkD9HY+Q5THjyQJzOIhgnkiSN+rh1lnXsjufKETUzRI6OBzPPuL1H
	 ryOdoBRtiO3TofHJZnmbs7CZdGwRWzw2oEuDS0H4EmR6JmX6Civl+AaU2Zu5n9CEW8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvDfgqUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF341606A6A8;
	Tue, 15 Dec 2026 17:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvDfgqUP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355008;
	b=gEgVl6JfhrmVymsp5m6XhBon+Nt1Jj/WRF3eCfmNyhpFbopb07T4PSPydsF+Y+LcrsjK
	 I0LeWDwVyw7guuxIc67Mt5ZFaeR/KCZcgWOBnAvjMwJh0PoTJ1P6yLrxp77kaghPqcP7q
	 zL8s8R1u5nx17j2SYx5yninrzn2nvZRUY3EX2SIG673nLCkCRd2DcAacTNJUp2mDr9yQm
	 ZmEaIza08YdreJe8Yh7NWp7Cv3SwJJ0bBQLX96csQt6lFrJjqxWMbysXaJy/h4OY/MtUo
	 BBJ3XXwZaJBWhjFphyQewUUOZHy8QWMuQDdxk5j0G+37FlznUHUQIZ257nmCXf1pH+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355008;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iygYQT56btGdpFP1+IcEF+OJ+vG8hsvLt5Z2i4Kj0f0=;
	b=dWsCKBv/9+C/J2iwTi1CFfDzT4+RGhMWS8Kjfhukfib6R9Khydresdm6keZxpVTZrBsc
	 FKz9sseYAnttB7goqaA2jU2l7/M+SZaWvsJIHIvAyuszZiCA0+b4YsvNgdgjyhkPz7O38
	 R1H1JWdodVbVom12h507vXRrlJEtfViStd9pmcV9mPN1vFzpBR99y00ngT1VDItUQlLWC
	 6iSTIUjc9+cFLkbPlNb0EEBaXCUGKVxh2gYpj0New89iGxEjGh++woIvZeW6tszrx2gVR
	 ySJbTJrLMhYSnIdgbY+FyoOqFt4rXKPJaga/h134vOViCe2X/jC8i1QVSZYW5ohyn4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 029101F01577;
	Tue, 15 Dec 2026 17:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355008;
	bh=iygYQT56btGdpFP1+IcEF+OJ+vG8hsvLt5Z2i4Kj0f0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SvDfgqUP/y3sExe5XTRJukc0U51VJl/E6e1zPKyhPu5Gva/nBEPOgUT2rxe2XL+XA
	 FnKBfSx2jtzrWlYhTE5xBl37R+wLPy7bLC3ShjVGdJzEMhGHdfGA9kzHCWOCBlmzgT
	 waINodWb5EOfbWdVgC79B7iqYPFvMiJ3tVhJAL0aSxVdZEvhf32C0mH/gAiw6xRDxA
	 2DYk3El25opYq3jyqqzmxbjQbm4PkEyNxeUd/Z6Jh2rPdV3fWkUVZ/Bojqj26VlNsF
	 voCX1RJY3ikstviwqE9rzdtrmVY116J1CkYx/iEg9TeNUA5a0DETx5H8homzTclL19
	 bZ0teMM4wxeUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7FFA4542A5;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 18:16:05 +0100
Subject: [PATCH v2 6/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 splash region comment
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
Message-Id: <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355004; l=901;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=zsUI76GxnlbHZgCbg5EcR3ciQj71W6RS91GkwvJNtIk=;
 b=+0t4jAKlcjp8mkvj7cPmi98AvQbnC22zX6lO1Oyr/imt5U/Z+HRj1X21o53jYzKM4331bZmLH
 PzvBZ1ha82BDa3bZjgxgxYpZZOkYSPcU3ZuLcWEen2J74iaChSKqBpb
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

Drop a comment that asks for the splash memory region to be named
"splash_region", which its node name is not and does not need to be.

Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 75d72cd1ff60..36c90ac86b6a 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -122,10 +122,6 @@ dump_display_mem: dump-display-region@a4a80000 {
 			no-map;
 		};
 
-		/*
-		 * The bootloader will only keep display hardware enabled
-		 * if this memory region is named exactly 'splash_region'
-		 */
 		splash-region@b8000000 {
 			reg = <0x0 0xb8000000 0x0 0x2b00000>;
 			no-map;

-- 
2.56.1


