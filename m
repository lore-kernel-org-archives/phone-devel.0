Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119643;
	b=scTj8iW4DDm5JjBybp+CzgEi8JtZVd5jviNuL7peGc3BRpA9C9loCw+BxCYbAear5RU3
	 NoS2zW+ATs8haQ0NiwO7pgf2TDSU7BkP1cNIkymUrwqYWkowD9GmgqKGADlxVgNRiTwLa
	 wAGIeQUpijQSNq+q0g/5E9fqRSTwHAs/CUKVXgAEbNj1ca7I7IeOcJbI3DjkmzQIcokJl
	 8w+aHI/jF7l0cTK/T0J3UgRFs+IwrVJ7Qtucu/B09mzxB60eEaBlK/6srf4H+5qV3PrPL
	 mrWnifQ93rP4YO+7IrRgowIFxZggpiaWN0HRTQXywe9UZqSh9INUPzFE7hJqYddpghA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119643;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x9RqgEfunhwxnFQzTsfcSBkhz6PyChZbCdz+vaXM3b0=;
	b=jIKw93rQ9QiYHu5IWXUU7DO9GXfSyCKAS3IB5dWhHCurMiA49L+tv+Ki5P8x3sP//rvM
	 RX6KnUOkDK2ZbKKzhGTOwerXXeAZbyrYCWvPG0Auh5YPZ88mYz1bbZ2/ujR5zNM43mVIh
	 YFNmaBGPA6UsPceVpAsKaZCM2o+n/UQPYhDmS2GciU0zGlASfxRvNytFs45E37tYwc5x2
	 bNygtS/9KJSi/sYXBdnPJJlMa04MyKxZNgJXVxEbho0H5cI8zHfawHhukl6vmt2YHiPo2
	 DlJh+3MOiyBo+Dp1cE4Z2XvEfnBoT4PETiSSkRCwl31CxluSVIHbxumdllb3cWRWxiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQZoEfuL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B938606A696;
	Tue,  1 Dec 2026 10:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQZoEfuL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796119643;
	b=E34ZaZZRwBYrVz+uG0CcL8eWu4QCwsOuFpjZxXxEXj0hlW0L8Ax4gXHzz0Hx3jQYK/Ap
	 c08QOA3v2YHlI7NfqhovUfnIygcDQ1yyzi93Qc20adH+xKsKIKEk8/uzCFkAW326iMAkV
	 a8B+mByM7BwhyCg7Ul073dHuIbgtxfnGMWbajE7pVy8qliD0X1j6LuLxgcjb8N/0FAxH9
	 kDl11JmmA8G10fF0fuw4lGMU+IlNNUPmYQZZO2OGSho+KunbtmDayEQL5G9CxTCsqiQG1
	 V6opLAMnyQn2jJGUPcoM8/X4LEkmNXIoq+qf09ixqqx0fOijx344ymxhitd/9fnTqLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796119643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x9RqgEfunhwxnFQzTsfcSBkhz6PyChZbCdz+vaXM3b0=;
	b=OcywyTFleTRNMqXcldnrPtPPzcBxfQ7A25GhCqaGyBEebWqj2bpgzr2pWg82eY/rSCQR
	 pZZb08EMspHWRvihRyuneNtnNxiIdeEY8CnZcNhM6NlFfpFJLBq8RTdZSPWP+hRsmgnZI
	 EYMsZAQvDLQhq/38TbKQU2qStD/kyv8a62ywC6yas3943QvW8qdlmI7GWKl5YDSZdnCeJ
	 gd6N5+nKHFYQJ74LhrI88fGnpJo4ZkVvHyQ+7CS6GdGdQzmo2wUKlof3sDC9Q33otdQYI
	 3IMoOqYlkPEnaCkEIUJp7klyBAPsgK6G0B64pejqR9LfGOSOYourQQqPMuN8AAQtegA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74AC71F0092F;
	Tue,  1 Dec 2026 10:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119643;
	bh=x9RqgEfunhwxnFQzTsfcSBkhz6PyChZbCdz+vaXM3b0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VQZoEfuLrHzuX/YCdQND37kGsNgwyFaHOiNvsnbEVLDj0c2Kwlas/YfBj2ReJ5DuR
	 Ng0/aTPZZy5W7JeRiInWC2+L90l+0zpw5Vfny0/HNKFTnzuadD6WwSjpwt3nz+ETVQ
	 3aG9575N1Yf7bt8GAUi2E6WkLPIy/oagmFYxZQX5I2FfZ22PVE+yYubd9eSM5wAzVT
	 R1MGjZD2QpYuxqFJX0+uz2AOfLXJz1x9SUOM/py7dc48cw46GAY3BnAhWCHr8E5RMI
	 w7DO7DwxjpOrUV7EUfu8gUcDSuMcYP8bxX9ZUGkn4KK1BXYKbOmj0jCi2ZWWdPdibM
	 vKzROHvoVbxWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F94E4ECF2;
	Tue,  1 Dec 2026 10:07:02 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 01 Dec 2026 11:07:06 +0100
Subject: [PATCH v5 9/9] arm64: dts: qcom: sdm845-google-crosshatch: Add
 display panel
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
Message-Id: <20261201-crosshatch-panel-v5-9-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2405; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=l8QBTJ8ref1Msq0JKQzugHzcJFNk74/gHb4UTuaLL9s=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDGAE+U0/0MoVY/VBjNM3S8GGojuqM4FCzH
 zy16GrOpHGJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 cnaUEACxDzPjR33vPWVDn42ZP3FWAdu6ClDCTSPHlZN3kml6k6+msNzMVGyZawZRze+l2JNSJRn
 N9UtQ6fc+OrBBt5x0jAuBOT3/EpUa4fA9YdSecz0+owLgGEZpTUKtsGwDDXLSWRU70ReZz2YdwM
 cz15WsYfbQV/TSV1HEW87viHOXsidr5lCOW9afDXZ//f5B5seuBe3MWenDxJ4ADOvnz1/8BnoeA
 geVPfFbgpgwyZyfqsL/iJPQZc1PXGX9MJEw+9jzpPq6cTVeiSLX8fTul2O+nzFNrfYnF8ttutIQ
 Tl9IqG9q1Ym7BaKjV8lOZC/bDRuDnj+A5dBBHPL3D/p2ZcyA1bl/7epo7GiA8ASoGhSNL2m4KKD
 kmp9XbZHKOxEK88LuzgGKVSUvDkw9humlSVmb+3ruHpWUxU1JpV/5zfAJvhwgN21liC/IfDfPHl
 6MBWJvj+rlsheVnVaanE/Q5feqDw1uC80y15vA6ngYzU2oQ1DX1+5XKpdbR7JYMWF7fCgjRg9vB
 aRdWfCyljz/VhGeUjmpvW05xazNZ4R68UUnXr3oIPRvYvhH6kL6LM6eWMB8BsFAv2N4B3cwqIDf
 lp/Fw8oYnF4ehZxGHJf/onwCi8DhKyoIK6VueyW8yv08v8xAMauJAzu5D/h5fnwNjU0oROauBuX
 KIQr+jCMRtKy7xQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Wire up the Samsung AMB630QY01 AMOLED panel on the Pixel 3 XL and drop
the MDSS/DISPCC disables that kept simple-framebuffer alive.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Petr Vorel <petr.vorel@gmail.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     | 60 +++++++++++++++++++---
 1 file changed, 52 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
index 2a81ca1d00b1b..3b788757b7303 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
@@ -10,27 +10,71 @@ / {
 };
 
 &battery {
 	charge-full-design-microamp-hours = <3480000>;
 	voltage-min-design-microvolt = <3600000>;
 	voltage-max-design-microvolt = <4400000>;
 };
 
-&dispcc {
-	/* Disable for now so simple-framebuffer continues working */
-	status = "disabled";
-};
-
 &framebuffer0 {
 	width = <1440>;
 	height = <2960>;
 	stride = <(1440 * 4)>;
 };
 
-&mdss {
-	/* Disable for now so simple-framebuffer continues working */
-	status = "disabled";
+&ibb {
+	regulator-min-microvolt = <4600000>;
+	regulator-max-microvolt = <6000000>;
+	regulator-over-current-protection;
+	regulator-pull-down;
+	regulator-soft-start;
+};
+
+&lab {
+	regulator-min-microvolt = <4600000>;
+	regulator-max-microvolt = <6000000>;
+	regulator-soft-start;
+	regulator-pull-down;
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vdda_mipi_dsi0_1p2>;
+
+	status = "okay";
+
+	panel@0 {
+		compatible = "samsung,s6e3ha8-amb630qy01";
+		reg = <0>;
+
+		vdd3-supply = <&vreg_l14a_1p8>;
+		vci-supply = <&vreg_l28a_3p0>;
+		vddpos-supply = <&lab>;
+		vddneg-supply = <&ibb>;
+
+		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&panel_default>;
+		pinctrl-names = "default";
+
+		port {
+			panel_in: endpoint {
+				remote-endpoint = <&mdss_dsi0_out>;
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in>;
+	qcom,te-source = "mdp_vsync_e";
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vdda_mipi_dsi0_pll>;
+
+	status = "okay";
 };
 
 &wifi {
 	qcom,calibration-variant = "Google_crosshatch";
 };

-- 
2.55.0


