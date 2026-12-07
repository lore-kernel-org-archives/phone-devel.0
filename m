Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627410;
	b=GQENmxYqcmSXDflwwu9ACys9Ds4qY/cls4r35IqpKqXWusG53R+F/+DiOrsUjOqd+b5N
	 W/Pdu/H7xSBzvvkXKXCe8K2GohAtthsZgX85hR53pvjIF7K/Mt5J4SNmX5koStrMss6UH
	 In6ymI9XtbqvYwUmUcbCojx2GZ8vDIcqIqTMCBZbcDlusK+WuMYI9cnWkESoTEyFC7Ek1
	 pr+6qBenmHYKrDLNuWzCx+1Oc6SHXe1bmikKqBwD7rSz7Omg1E8Gn+vXDN6CufMnoKh/5
	 MVouuaiGV0M9B1rcw+WfYXM2Z5TE0C9QeVRqcaVnBVi8bqQz+4Vfz4FVax/mSpx6haQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627410;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=wxd0/xs0RMML3j/0Uq6DfkrtV3pxX1HRICYBgofG3WU=;
	b=HrNtzimqhnOk8wYGb0spVecn2DqqiSe38tgutisk9vDBxvQrwk4mqYJ51qyY6zJ7wBja
	 nCaPsUx8uEEmPHRtZq82+BLF+WQY/NZYD4EpS1A7Wz0NZl+A4qdsQRlfsKDVFm6tKQzqA
	 D9zbdbFDjs8DJzgd1oReiq/X1EDjlie1Dz/aeBGXvjs5c1+cfhinvgVBL2Et5qfwI0dX1
	 KwoD9nTI6KaoSY1uEqnvoGs1l1Y1jBuZFPd5BDj4PwK7rLzQbcC4nOKOGHdvbfew9cQMB
	 cXi9OU3w3yVWqupFR4IFLCo/D0QgWJkZpHz2uo13uCiub8xM2LvopTUYWulLIQkg41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b="FwKvxpC/";
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50A0606A33A;
	Mon,  7 Dec 2026 07:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50A0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=FwKvxpC/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wxd0/xs0RMML3j/0Uq6DfkrtV3pxX1HRICYBgofG3WU=; b=FwKvxpC/OywkbMD4/4DCRDce89
	l8Zu44RBvt74aYFfGLQSpjCiUttMV0SxMNmzBjRpqcGdJXAD+EV0KXQVSsoLZbfa0Ng2FbjkVJc/f
	tqwYavNvGkz2ntA3ZJ0jIcPLpGqmPzBr/rM3asvq8X0As4BcOOkEGoeGIDA612NGFFS0=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xaSrH-0000000GkMm-1lrg;
	Mon, 07 Dec 2026 10:09:59 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Mon, 07 Dec 2026 10:08:25 +0300
Subject: [PATCH 3/3] arm64: dts: qcom: sdm630-sony-nile: Add missing SD
 card detect GPIO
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

Similarly to other SDM630/660 based board designs, and also according
to schematics, TLMM GPIO 54 is used as card detect GPIO. Missing
cd-gpios does not cause problems for linux (driver falls back to
polling), but is needed to fix SD card detection in e.g U-Boot.

Another note for Nile boards, due to combined slot with SIM card,
this also can be used to detect SIM card presence (schematics call
this GPIO line "SD_SIM_CARD_DET_N2").

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
 arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
index 2461ee6475b8..14b7f369febb 100644
--- a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
@@ -637,6 +637,8 @@ &sdhc_1 {
 &sdhc_2 {
 	status = "okay";
 
+	cd-gpios = <&tlmm 54 GPIO_ACTIVE_LOW>;
+
 	vmmc-supply = <&vreg_l5b_2p95>;
 	vqmmc-supply = <&vreg_l2b_2p95>;
 };

-- 
2.56.1

