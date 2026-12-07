Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685550;
	b=PxSDwKE8enlXPcrZZBO5438WXidPPQ5q2QpieBauZ/Gbuv4J6dXOsLsS/8uVw9kxm5Jy
	 69BJIli8OldMXLbuDXjB3fE2vQz5D4vEuEdKs7UVD3j7sg48arcGfsP8iUwIcfWYAnyra
	 Gu9wF9nHQCSqNu21JpZI1LMZ/GXZYPpHa4WZGrOgVx1WMAPWr8pJI0Dps/xCZm7BhefVw
	 7CBVjI0MH5e1eFVbwqTmWilSStdLnVIexmfykd2Z9BrKvgNiSwWEs4bJrOc/6x8tCOFz2
	 1uyjnxtTBIvRz1ySMXtci2j7TPGy7pVezB/HTaQmstZoxpOsJUUZnS21w1wwXH+wHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3ehIG4Jj/dBVBCq/Tu1Quj0dDNgNL0uD2vhGnH35+d8=;
	b=zAogMLkJRaLOy2XRnuYSuG8zMQsfas/HJtOa96wIKTCzh4RGG26NO5dfJKyqMh5jamkR
	 mRDXjm/MqO/RwWU3HtvPCoPQiTYLuqcWkHcX2zkewsatFXxsUK/kWOITn1o7J657/Ihnz
	 0X+FJs3PwrkL0LsfsZEaFGEVI+PdiOzQ/RqTVw2B7Bx4kVRIoGl6c1fZ0JqbV77+ifu0t
	 1LWOub+CBBFXSfMN8bmS137zQoM8mPoksgA1yKWgiajlehm/koy12PBsaDGYEVqoGTKbc
	 hUS4OpOPoYkoVxBf2Hs4+5XjjhCRb5w5bYIBDY+U1B+a5DDByIEgIfVkNUd/51b31AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ0lMqo0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629A5606A6A1;
	Mon,  7 Dec 2026 23:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ0lMqo0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6FA21F00A17;
	Mon,  7 Dec 2026 23:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685550;
	bh=3ehIG4Jj/dBVBCq/Tu1Quj0dDNgNL0uD2vhGnH35+d8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NZ0lMqo0FBw87wdtg6sMA+ELRZEsI4spZGJ540Stwpef73mq230tBF2rnfFCQdkoE
	 xIqO42DtUSmeVFap5j10qA80mYgk+f8d57CrM6thAASWjeuBHCAqEHWtdUfOQEBshW
	 GcixUM0OJG5gCQyrYDGwCDajtj2UhM2TGpgioblmBZ4E3fxykCiT5SytFV4Lg6Lh4Y
	 qiGYzupGooJ2fUzNmQNqYhLvAk1bdlsFf0XMuocLNuOEaYnOBvy0A8OGfDQlmNhSqS
	 Ctg/Rp56/Yi+bABrw3RB1MIauHlyAVYYIcJrvRvrso87ovv2iRBMx8fyfjvozUX3jx
	 fbx4KWC1cSDzw==
From: Bjorn Andersson <andersson@kernel.org>
To: Dzmitry Sankouski <dsankouski@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Petr Vorel <petr.vorel@gmail.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v5 0/9] Pixel 3 XL display panel support
Date: Mon,  7 Dec 2026 17:18:44 -0600
Message-ID: <179668553359.339392.2601417347695723913.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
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
Content-Transfer-Encoding: 8bit


On Tue, 01 Dec 2026 11:06:57 +0100, David Heidelberg wrote:
> Introduce Samsung AMB630QY01 (Google Pixel 3 XL) panel.
> 
> Includes refactoring and improvements to the S6E3HA8 DDIC which is also
> used by Samsung S9 (Korea version).
> 
> Patches 7 and 9 switch to the new compatibles, so they must not reach
> the qcom tree before the driver patches land.
> 
> [...]

Applied, thanks!

[9/9] arm64: dts: qcom: sdm845-google-crosshatch: Add display panel
      commit: a7d4ee57906286476f45b136e247df4d2e60f071

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
