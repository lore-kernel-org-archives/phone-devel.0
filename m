Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854076;
	b=WBRA1lqlbp0dRIQNwxeISyLTit2OjiSqSwG0k652yRXv+KhWTx2r/1Unp+avkyR+xQiz
	 Py6TBYrcpP2g2JcabdB2GXg7Ahc15ky/Vxaj4eQzi7mSCtbbqb3b717GNHDWzAbrBi5pa
	 fkgRCmzs4cN9S3IMvH8pLkvnUT2ArvY3Y9z41pcDcHq7qZNBpGEEferCqTuQWuygmNOwn
	 eDUkZiFS9H9oTGjw0CIPNEKQaTU1Eno2bNjhs8fo2gpodF3FBkCGvPMmkLqfMHY++HA2r
	 4XT+qlxxg5XDFZLVtZbFIw6H2pBAIX7H220kUAgqkGIvxYcZnxF+EZ3fl67K0rSqvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
	b=CMmWwO4fcFylD8kZjrXs2SL0bgJLibhJG8JtOhZN62npIhMdKOsUwO9QwijgQniAjFwa
	 S57TSAEtB5ggoHWlFcyspT68/tgwTWnOa3YXEVIkQ5wjbsBTfhDinq0Ykh9url0aJcOWA
	 qsaO7WU6oOt1y3ZxaNPhkMJjiSAIH037ULZpubNga/CchDUrXSaonWkMu+6rkx4PSWMZa
	 J/pVeL2kM5Hb/7x1DqQOy592hoi967u0fJPaXG1y1Wm+N8bR2ZjVvgPQzWOYhCI+LI5k6
	 SFpVyGmcfbfSwlLAyEIhxPqhZwTj9DqjVAb2FwJ5UFPupfTTF/vQ3tBmxK+206e5pWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE6F606A32F
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55725f83eeso181601266b.0
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854074; x=1797458874; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=Mez3NPkPXHx55391F+nXW5CMf5nDW0CQiSYmvKhxPQdWcgslTACbcpCOgOqiBr1R3h
         FFF4pdoST+/xD63PmjwSwYb2ZeV65SwScDGqUKmsS9oj5tAnYk9uQ487AjCjKWwQdo/D
         Ld8i3Gg7aHTcYL2Lk2vSU86u2vBQqhNFGnL16QLE+rENyS5+e+eG/xiNBd8RhegkE/S/
         0URebHNRF62wVXWaKHCxppOz2to0xteKXvkRHL0WjXUBakpDzJ9JF2GAryhTBvUc3EKr
         ldbZ4zE5rBoBki3sT6fVaNjmPaCjm1gSvUhtevFR7gUakpcHdLLuLWoGCIztIeUEecmY
         QnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854074; x=1797458874;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=fSR4bLqWUA1c+LYa4XhQedByLMURuIjFU49lcaBZKNYXMhpc+xzRVSbiSVqccL00jS
         XlARqajIt2QEgiideV0Cgx2AStd0G3sVB9RgJtsTw9v+6mG6dG3XGbIcv4I1RkqztEHm
         eDO6aTKs9vzBUg9w/M7klPJqYKFOv23CIfVu7P9J6Wmiw6naq3OjIHsE0l60yyjUT4Go
         pTC9Fljwv+UmpDXeAF3C40blzM8zMRRD8++ti1vlLMudJnZ2xD/aZ3Ub2E18aborx8ky
         O8ABwebHGPYvUv/eBdm+3pLNMYGLvIhTcQgfXVs8DSQDu71QAh00aosZG0pWq0ZVYu7r
         bBTQ==
X-Forwarded-Encrypted: i=1; AL+hErH4V7A3eKU3HxuCOQOxWJl6ft6EAOfj+3uxkt3CIK3DPiHhykMwrdH8Q3G5aCvnhGWFWM7sQ+ZsnrLzYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgffgEcluFXXNNc+ageko7ilK8HGaBjnTFz6j9d+K6BK3ipvst
	IkiaNpSjYNqJCLyVS/vQsz5ZDyVX2HGWooZ9WVW9Q13C5AYRc2XNZH78
X-Gm-Gg: AZFdTZcyuCODlVX1tjPb0GUuBKNKsZaCpOvgqHw9EU4LQebbitMGHqE5tMUsfUFK15L
	V7VEIR6aQmR4Is4gsgFt/McnGzrODfBbQGujaQ9tQ8Zioar1rQOIMX1mLxLEGPCJxkDBGJvMU3m
	BCDNroLXX9WDTNJ1ltIjZv1IOBKXt70hyaOyrK8UpBWE4/c4GMTBQSZF4a8d6jedAjzZKrQBc0C
	1bqmSeYHSFZgjrz2rD27wMAuNiWg3svT9S9+vAk5gov9AYyqlQGYT+B0rtTznTUW/66XSjxsirY
	KmGoT4v+ouCHBDfnGflw5S1O4T6/HKrR4Mgraspg6999hxF08LMGEOafnhfxGlxbW/AGWSUzSXn
	BmqcJlciyAaNyC40KmSfM8axttjcotGxUX8hvFTjTVDjZFeqTxf5fWbSApQKmdbWJmnSHt3kCUB
	ui1Jnuvf4mYeAy4MTeII+pxLAz5PLOEsbQ5AOnz+LZzj+3pGKG6CYBvtpYobFrGpacxoMN3uoYF
	V8gD9BXKPuLUP89Dtz2wOzEM7i6KSzfMCoua34hJBKbnbk26P5ue8dDBV1yYLetTF/kijx6yJo5
	FVgVq4V9r2H82o02cr49Pjo+hlSXsvU7gGt6o0rJAF82jRfUY+UxiOYOnMfHrcB8
X-Received: by 2002:a17:906:ae03:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c55961dfeaamr235395166b.39.1796854074129;
        Wed, 09 Dec 2026 14:07:54 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:53 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:42 +0200
Subject: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  5 ++++
 arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi |  1 +
 4 files changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..5348c328b70c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..65aad0f4de4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 8ad5d3947f59..4b7c31db0c4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &rmtfs_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &tz_mem;
@@ -585,6 +586,10 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;
diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
index b9cff60efe6f..8703dcd0021a 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &rmtfs_mem;
 

-- 
2.56.1

