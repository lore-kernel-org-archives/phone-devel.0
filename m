Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797168223;
	b=3SESFQ2PkOoMoXYZUnXWdQj0ySRbVrijd0BXkS2HQVd3ke3OXNkGUnDKQs7WTiu1bmn8
	 hOd125Vbu/5gzch8dNk/BA5HmM8MLYLR51pN0ze1ruA64OJs3vMW2cHyamjSqXVTQzDUM
	 DRY3HQt4v9KE719MuS3F+Id9G7NcwRG4I7usbj63ketqJgAL2FTx+2MhZL152brUiLUYG
	 TjecDu9oXNnGYXaRedVYY8YatEspDyOgFc5bm1Xrzc2SZ648Pherxdue4BUxfuNpw5szv
	 Wso0KccBviRMOCvsgIOH17S8AChvz9weY6otZLIlOLydd3fLd56GKyLkdMag44CgFpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168223;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vnIEcjlQaw36U6ciIrxEC/6O1asBa2KeQCs66CycHMs=;
	b=FXaSOdXrvohOA5/crAE1MsHhSJPm1oVE7siTJO8oRlrjyA4fVev+im0JgTWT/TyZSuID
	 vp3HJDBoVc+hYPkh+qJHbLa2XYQ1Y0Lh3/Nd1dmo9JNImkp9j8/4ldyavE7LDvR/7winv
	 SrSkrhoLpIOSAkERfuLhDDTjHg3oyCDJgAeE8Uj2zaGI0cOaevutmcpBRbORAqMxz5Kxa
	 Nk/4MIVdjtuxIL5ApT2z3xEVH37MPCZb3vJP1jH5QONkysDnKuWQ+GzaYdQg4uQ/XCvEX
	 +taBZWJCw5tBKe/byxlF1Yuhvqy+e8CwHtoa4tHdDHgnlzQASlVWanPyRll5/F/FoiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJ49v+Ri;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727CC606A331;
	Sun, 13 Dec 2026 13:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJ49v+Ri
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797168223;
	b=0nluYkzLM/SL+J5guAcQG7RZyIcCU67Q+y/cpql0aPdU9QB3CKRrwRJfA697ZAoz8Z+S
	 pK96J6p75pweyyjHkjWCpWx8wRfuuZFVAvAx2aj1o4fBTVJylHGBGINMlja0m98n61lmT
	 lGRhSYZp+h8/OCciywg9BoRJ/Pp8d1fNNw/i7PpcPFOPZMsuJb+j5lo69FFlq2Tj7nyEX
	 iLVyAAlBAzxur7bgug9E7TwvEo0y/wGJqdPRPUgRrTYEHbzoFiTvRvLxXt0YwCm62nYtZ
	 rTcqjWNQOmuPlJdaRDB7zIOJFQd+hUNaQruOt3KcHX0EWJMKxioG8rpLblLsw41oYPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797168223;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vnIEcjlQaw36U6ciIrxEC/6O1asBa2KeQCs66CycHMs=;
	b=IPr9+L0udG0iThqLVZxR2RQ6hnumNAB0aDe9VhI9uIvF15OE5dGaXEGUyOd+QgJ2MSgF
	 aTFSQRaFgS2djxN7QEfBiufBKFXhrbIemFsztDhbgMC8iAbIeCDP52L9y7S8KlPGymAjK
	 JHMjf2ywkeCQl/fB9cnH7AsWdbOPg6jMtJMt+pI+JsujgbDf0dbcG7MdGRRVPfcg029aG
	 4rxbsTISdwdhhKkuPaMvi9ZyrILjFgjTfJRRJYpqMqJt0eL2C0Yg9UI3O6JqEjwS0gw+i
	 +nfWu8ftCYeXaAH4UqmpHW2v0SLPaEOy8tP+s9pVVb8sRNqiw5GQUhfIe6vwWI0HfIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C0AF1F0156E;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168223;
	bh=vnIEcjlQaw36U6ciIrxEC/6O1asBa2KeQCs66CycHMs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PJ49v+RihBP9MbuvOXcsg5d/AEft0aizpUglt/f9/VcQd7cilHq7RF5BJES4v5rVo
	 HmjDnIFuOdRZmx0rnyI/3e4xAMUB18ni2Q1AqPTTBIq9MCn+VlNIMr3+Bfk+Kkbeac
	 YFjpVNhqUkiMTj05Vr/DL7LB5uSE7IxWpe541pyeXwDMq7ogtqyjNO0TRrzhSHpPy9
	 jadF+Tk8WplUg0aBzANXmrNKAruZeYgZ0PCJNB2X9dN9fcD/+GzoSRWOZ8rdaMKfnf
	 HV81POHB4YsCNtVhIQOCTIMlRXU2otnDayVoHkJf/cej4GaSdQ/tznzKeSC/DToTpo
	 E3raOGHAMoUKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D89FD534CB;
	Sun, 13 Dec 2026 13:23:41 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 14:23:38 +0100
Subject: [PATCH v2 3/3] arm64: dts: qcom: sdm845-oneplus: Link fuel gauge
 to charger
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
Message-Id: <20261213-oneplus-link-bq-fg-v2-3-971328fc8f8e@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=915; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=FdAdFo7PbExqN9ShAxD6WP4769EfxNBWQnMQOpcvhk4=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHpxchEWVBB0R7NWlSuXGPSC3kFspkiBDjY1H5
 Z/Y3k7JA4WJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax6cXAAKCRBgAj/E00kg
 csiBD/sGQLgXItWevQl9rBhxA74gks4vSeDmRWn4T18RNFh1RupKIPILmPKckLjbELy9OaVNypk
 YQzbm0hjSSh7pa07hfEi9NB63AQ52kCPBG99nhKYNxx4aD8nvM2fpeGoQpCFxzbCQSOjJl+QGFj
 DzGiY7rIGSwbp+Nq2vpsYzzdBZWBygo5NGKo4kOufpraEAEY4f7BWs2rUcAEqaFiotVvDgX+ljd
 lIP6LVJw8g4zkkyAEUCgJU3/xeJwMiEv7rRvVrfL2G45xUG8Pc3Nw7BtDMTLy+7561ZkGdE+AVs
 dq8pdNoOG5bTpqSe3d+tWwiLMezEWKx9QFjm8KYwYejxnI2w3EaQWvWPiOlOK+s8+mHTXedKqNq
 GlDorpJ3f/Z1RCm/1Bg0zmAe4hyE74QvRGBZuX9J2kbSm1K9ntFF6lS2nBHYsujYFfinq15fG/2
 9n1fkVrNHuQtaH1aR98HrDGcTrg1EOPaz7ddWyCp+4DaWSUaGFUL25qnQxfLjKcJLSlRfiM9OI4
 Ttrwp1CpBSYrQERdu1+HXDArjJGAiN6iyR1C+M8ADue31smvB3UskGePzHZ8oLRva7/QvedqwZM
 kIUnRexR+H4F+Bj/bQfhmQCdqJvkrBPtJ6KeJESQ+5yFQmf59rDvpuRYax88j8+WPsaaOi5hzfl
 5e/gz2by6L52WDA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Reference charger on the bq27441 fuel gauge node so OnePlus 6 / 6T
receive external power change notifications from the charger.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
index 4996ce24fee36..a42beda065703 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
@@ -506,16 +506,18 @@ nfc@28 {
 
 &i2c10 {
 	status = "okay";
 	clock-frequency = <100000>;
 
 	bq27441_fg: bq27441-battery@55 {
 		compatible = "ti,bq27411";
 		reg = <0x55>;
+
+		power-supplies = <&pmi8998_charger>;
 	};
 };
 
 &i2c12 {
 	status = "okay";
 	clock-frequency = <400000>;
 
 	synaptics-rmi4-i2c@20 {

-- 
2.55.0


