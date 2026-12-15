Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355008;
	b=mhCD2HrnG6FkTwqjbJcyN1uezcrBZhepdzkyxW8wT4SSPWPg0fYkw3WxiFhVwsBMGS92
	 fpXRVqjY8ajMbZ+oGi3oh3VO4Tap1q+dRc6QHek0hmjcnKDXlSaHFAHuIQgQL66uSPfBX
	 OaILipDVw0Z9dC1eS1ThQ3wJNG6EP6EjZadTBRuDTNitbGWwTfZ8g6LQCrGWqfqPhQIib
	 xjyF/QpYgiJlkMh2vZlsr36h9FUCH0lXqxw7vogWH8Vtm+8FiQbWiQHmqs24uzTtxmAD4
	 SQmeh4b2+rv25Dm8HKlnMUdhO1kU/OyPCKTlPnXK1XnRHHXrt+OuFHGWNjEktMabZRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xMW7NPS4iqqd9qXiMNBbeLvS7EvmRjMUo09HZkDN5Co=;
	b=pp0pml/+7VsJSP6bWphpA/ZvVc48MFHqCOKylJNBGyVGIcto6sdbXv2mHrm60w0jZcq1
	 KlsY6mMNQoc1F4H/oO0n11884rfV+BuglVAoFB/fcnIZPtty4F1k5Ry90QnJTdDrrkZ7h
	 DL8uH0Ay2vMAAQjkE031IWm+aGNVj3/UtFDAnAMAJP7HyMCh5If/A05ivVWrbMRHuXhgv
	 CmRQpjcHMd9+QiFNYa0m1nuvy/yGvMoaMFJKZY89cOJv6KKrskrcaXVkNzLgwvFzcefxV
	 OOABKAi5GdTl8bgCiDbbCtN+2esqA4gOTf10/VjM/wX1uES+f/6/H96mB/gqC9tHCSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jM0Tsy/u";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B56D606A697;
	Tue, 15 Dec 2026 17:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jM0Tsy/u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355008;
	b=d3ShSjAYopDe7mofVvN6lRPwSPe4PrkWBmaPhNwdFgJxYguEUskt4SPezyXU20+WVKlr
	 6veyo0Nujov39SrP4/W8+jT4gklZTZayatiQppSjOK7ysxPje86ORIpV9ali1JE2RgIrW
	 Uf+c2m4OXuHm+QD+gAkWaTIb8YXdE8t39o+AAIbqgCGambAgePL3+gWZME4aHsrMpMueJ
	 xlgvCpNye61IXooWLGIzPrApQsJ9OOn/bzqoDTsCUBH9Vvrwbe/kKg2sjvL51uPTGWB71
	 kOHSCMQE5wOXoIT1x0QUJtMu+TFz0549SbTcXr7Kvsfb0hfVTI8xrdh6vzqA8t7R9Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355008;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xMW7NPS4iqqd9qXiMNBbeLvS7EvmRjMUo09HZkDN5Co=;
	b=zOhOJkNduzgP8Od579fsa0i9LbJPjXnSs0qHXkJ8MgNXP2SUdQgLfEANYwGQkYZlMicb
	 yBzdoMUorZ2C16eTgoyv0BhUoPvLkOf0XfOK7t//A430k36loqd1epPygtQw6ZH+W/yhj
	 MMgA6JXXeQi7CQ8IBtCyPntfW79YicKPGslt4rW+RqAPU2JiMWparPQuJzodaIviMnyt/
	 BtdrzIITg1GO2lFHHm6M6FY44tLxIKmO5S219+NiCgUB8/aka3x6UzK0R87CulelxW3My
	 KoCyLnv0Sdb8vzes26x4W3Rsyfwz+BiKG6wxRbVoQIrD4y2mFUrEbIsjJtbbtAZR6fQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 884921F0156C;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355008;
	bh=xMW7NPS4iqqd9qXiMNBbeLvS7EvmRjMUo09HZkDN5Co=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jM0Tsy/ushc+xhQnib2ighufc+iDd8KtqqgxDo+hYeM++Fv4k+3YWsQ9U1V+Mp8/D
	 eFN+7Ko4QqBohvQ5MA7WMHSkKf4Ev4co5qmE+7I8A/fhIOlYhX8JF9gUUlxM6TLLD6
	 296jQ9uH8PAbFzu7VuTRlBJD5bh/DO1c82WktUnWL3Jp2OIMBG3uRJ1/kR0rffNTRo
	 korLKPEQwh3Um5XtRcuibGpIq+w7x/5CwC3kvdfspWjPJxnQ7+yykrO4KJhPIzEdjD
	 1VXPLH/F7o2u2lhoUUva786Snsl40MgR+9NE+OwEmwzmPU2XRBA4fg8NljqW2KYvWJ
	 EuGzGtHj7y58g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 186475429E;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 18:16:03 +0100
Subject: [PATCH v2 4/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the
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
Message-Id: <20261215-upstream-ishtar-dts-fixes-v2-4-a5883c2ebbc4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355004; l=923;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=mvKJYhRd+PFNICXQqp0F9Q6DU4Ajw0VnP3SGPYtuvcY=;
 b=69y0rE0rNk/euzLKwjNr69RGmdGgwzQwV/8CVstY4BXX+pKkgrDio7gF57Aa+oOUP6S35hNE3
 d0dztNTgjZOBF2Imh7dq1RRaIizA3XQ97rX4BBnno3j5gAYdzeZ9ixm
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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


