Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627410;
	b=wScx7nWl0OS7K0ion9soeO4t6kKHMTVzOq3DVnRefVAL03C4DUW/qLa0k7n145xJRbvl
	 jFQutlOex1S/4/3D4Id3HU6Wasff8vqBm9qYUgf0GsXE4y8HTEqmlkq29hnQoXCgqzhpn
	 ECteOzH6a384SsTP1XcUwqOYEgQPO5MOsCaSpDPuuhJlRdZffhGGhOfht2LF5jGpCXS5b
	 VW95wFFn2lp8k350yXCGIqd/s/qKbDUW8qXprrG7inftUMM+36ghfg6mwaBD+uZO8A/bw
	 aQ2ym8d7N/zlFwD85/mLeDivujtNiVartlu9ZKztRm8hA2MEhtHJfawdseKgx5S6uaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627410;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=hinU/ss0647lsSnNFqxIxZ1mCW9IkJLbai/nHjqpVoU=;
	b=p1ebagw6Q8ftm3h4zypePgEPGwuEeCwcL9VZBllmUEhClkze9r1f5jyd2YcygWcalNTJ
	 d9FTWfx1hTjp+wrOE561/dqdwJYmks3+OrABw0iq5yTSk63ecfLbLkhmTKIQ2YjwM34XW
	 TTLwVxS7h+lTMblT8c7EXOFefajOCND5e+iIoY+WYV19uL4LC0XrYsGprFzczN5V8X0QS
	 /pjATt/0QsYkecThzw80Dk1KooJudltV5EnDkNaRXtCech1255N850rq61nKQPQfIpcYQ
	 rciDs7ogXA/idaRowz8ugcH9iajcgwMfJOLjXdSH9b4tZaDj+wWqmQX4cssa49n0ncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=isoov3bo;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FDD606A339;
	Mon,  7 Dec 2026 07:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FDD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=isoov3bo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=hinU/ss0647lsSnNFqxIxZ1mCW9IkJLbai/nHjqpVoU=; b=isoov3bo2QmzQDeDxblsSSIONi
	nihXf8B4RKiYrayIyiKqXokzDreQVL1iwkgDFb0Js50OBe3v2Ee8eKgjU4t72hIPKg0zvgdCMk6Cu
	GN+qiSlsUobjv4Y3cwpNEn/hC2htvHkR6OxT0bKNcPDlB1DJmAGtolj1c3zcssS7t9W4=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xaSrF-0000000GkMm-3rXN;
	Mon, 07 Dec 2026 10:09:59 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Mon, 07 Dec 2026 10:08:24 +0300
Subject: [PATCH 2/3] arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen
 interrupt flags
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
Message-Id: <20261207-sdm630-sony-nile-some-fixes-v1-2-14a00d0dba79@minlexx.ru>
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

Interrupt flags 0x2008 looks like some downstream copy-paste, because
generic GPIOLIB code, used by Qualcomm pin controller drivers, ignores
flags outside of IRQ_TYPE_SENSE_MASK.  Probably the intention was to
pass just 0x8, so IRQ_TYPE_LEVEL_LOW.

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
 arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
index c54f6ceb350f..2461ee6475b8 100644
--- a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
@@ -169,7 +169,7 @@ touchscreen: synaptics-rmi4-i2c@70 {
 		reg = <0x70>;
 		#address-cells = <1>;
 		#size-cells = <0>;
-		interrupts-extended = <&tlmm 45 0x2008>;
+		interrupts-extended = <&tlmm 45 IRQ_TYPE_LEVEL_LOW>;
 
 		pinctrl-names = "default";
 		pinctrl-0 = <&ts_int_active &ts_lcd_id_active>;

-- 
2.56.1

