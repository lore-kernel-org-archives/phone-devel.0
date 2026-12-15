Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355007;
	b=fCb1owwqOVf/GNVEzfzkNS3mIvzCSbv83sZAdXWjplpgrRnEIPC1I7x2YPqlXu4Uulvu
	 klMWFC6l3v2oHbGeQ8+jGPiP3HW3NmqdLKF4vXHUYwqo+md0lhvqheTM0OUOT/kkIEa5k
	 o61Od6/bRvN6VaiqLx6hq8583VEsDtCx0uI0AX+HBLYnG9cZKFPXvutBEviFw5zy7RFVP
	 UP/FJ/lTqc9glK67PocDZCn8Cl+qYZyZta42KjXqPjwDvdcniBd89JtEhofeZl+BLx7GT
	 glTjgSZI2Rwa6bbANPkwCfV4rCdXofWOHL1tk+P1Rbklla6+a6jsaCUfoUUCOtUgNuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355007;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKo+QnYmUsQQ9OPaLTTIFErqht2rLuCIthZ6LfLiOJY=;
	b=XSxcWy9H2JpTcoW7yAqNhCeLx2hZkrBMNewnJydVbHQibG5h/0aCBIK7AzgN1RuJTPcS
	 9KwRBhjgBgCwzZpswo+v3fSDd7SD2n3vA8IKY1IfJie2ITQDVC0W9YwuHD41wqUg3qihg
	 TB12G9j1sY/tYmJExxxfaZxMg7h/p4MVjGlcFP8qWb8o/T8Hq2VzUdII741x1/g3g9jWR
	 1pmCsjlXnzXrwByJGAoo75DdA8G6Kh0g0S/pXuqef24oXhA/kA4jSqhNOvfwIWqHJBJOJ
	 XzO+RwoXj7lBNQJPu1mw2amrz/Hru383NoiDocKy5GwH+Z38AiXH6eMF0J5IjgHUPtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLohTZlV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B161606A326;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLohTZlV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355007;
	b=hsjhJrgkXeVtLBH3jdeHG9X+ANpzUWHzfHuMSPim5XITYnq8LTlfocddMwL1MA9YCB1C
	 BkffILnUq2eXtRieZBrs0TZ3OfOu04r5vSHjZYubEfBcU1fd/BPJS7usxSePCe37cx0aY
	 l1+HiKck0IGlZdg2B6hjQJWM1I3EMktenfg9Q1jc7ELNmLyFIzfgNljV8B6mV7Kd3b8I/
	 ZpPFkMpSNKWx9Qlcb4tWi+LKNDh1LxvkgzEdy0ErWOUjmfGOxhacSEA7IdITOI969AyHE
	 liZUgXo9sruQS+Mq+eU6f1ItneBY0OoaaztGYwZVv2MRQEOBH5NMWTFASu61NV6GHlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355007;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKo+QnYmUsQQ9OPaLTTIFErqht2rLuCIthZ6LfLiOJY=;
	b=rf+oBc+7Pch/5UuD6jm/3uzl4ZDlDnRAKEe33A7x4vm94BwwJI6vn1i4DRd0+Tji089Q
	 row+q3wWgGC8h8cHoWai8S7KLuXnaZnx9iMbyZ06hx9hjYAY0CfJEa0l09lpP6p+AkOk9
	 n7EbkEjNiMNHbD7z1GDGPBkk46CT16WAaW9EtfKDWGj9/0Ttu3E1T28m7vfOfkkIS8akh
	 /VrebYO3p1pIV32PiBvTeM4UMoB9Ipx6vwVETDCRGe7Ze02GeUgIw26WtEMnFMABPXSSR
	 j1VtxLFUrs2EDkGpW+4NMjJhEDJQHPi1GfRzORHGOnQhS+OD4XSIkhKm37cSQBMyCcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E35B31F0156A;
	Tue, 15 Dec 2026 17:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355007;
	bh=LKo+QnYmUsQQ9OPaLTTIFErqht2rLuCIthZ6LfLiOJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OLohTZlVT2Gh6TOB38+ByMGWwV8Gx+PtjYVb97zgMQUTXIYeZ28qGIaBV3EGLkpqA
	 UIB2cTQSfXehoES7v47Ef0LiV/IZggX7le2H64C3PlRRKQF0sHCXCM2EV1k85qTAOS
	 J3eypL8C0UiaE8pcNw8lizQKo2OOinoIGza3E0+Fzb7gBdbMLPg5cxzpOtfRL77Gnn
	 vAo0d2SOKtjQX3fB8svWwTDo5f5j9Wix2WleVC0pcWMbhURBP4S7IOa/RhtqiNgGUk
	 PuoTlwu9x92n2tITSzPUDUO+q1t+t5iRVVsgTiRsIHX81UrBbe90YGnt05GNPpUESu
	 9VClHNYXgEReQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7012354275;
	Tue, 15 Dec 2026 17:16:46 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 18:16:00 +0100
Subject: [PATCH v2 1/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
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
Message-Id: <20261215-upstream-ishtar-dts-fixes-v2-1-a5883c2ebbc4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355004; l=1143;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=Q9OiehRwiSFZglCbltL05lDxJcenyheKQC+U0OtZngw=;
 b=QZfmiSm2Hmljz4+kV/bZqXhnQlVlU+e5V+M0vHut49fIHF8XSBmLM6md3srqk8wqtXm0XlIjb
 nH3e1KEDmXqBI7u/TorSMPCaaw5H6dIkozr53abtoFL2TVMu5cc0BTv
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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


