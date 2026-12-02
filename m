Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251661;
	b=exm6GMsXxvV/tQd+rjRpm5SbhWYAo8j4JZqqk/lWYEIDi9Wa08NE1f3VFmwmlDeNrsN9
	 HbGhXcvf8cc+FV/uAykB6s4+BcL/Ny4rPfvZem40/Y2KvfbZHPGkw3Y594y/kLHb4baD/
	 pR3f4+Ak0r1jzxFSWgF8GUPLD1gnH7kCh3IQOPGCBsqDMe397cZIODcsmIIyN67zQScFA
	 aCxzJjgHZ+OUvgJsnyXiMhXkfEeU+Ov7/w8ssSzcwX//X3uXJ80psTC5RoapMQZizKD88
	 O5k1u2iaY2Wif8QC4VqjQw23iw8Gw6ZBuN1uWxmldZn8s47Kv7OaosfjPdqJ/MsDifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aKwd2lakGOR8anohevj++ovsNiOuv0aGwbOIkLxy2vg=;
	b=e3atAUaEKnEGMfXbP3LeLF5E/xYUrvNm6TgAk3GotGirqXjHUs8mUc0ay0khUzOS+Mlk
	 eZWi/PQ3+qdbYV7/tauyjh8Z4pt6ao7EwKw+69zuJEqMrmvUxE4Xv1/gROtk5XMZC/L4K
	 PWos0iR0k8sNn82saLoE4omF/UzL9L3ixiZoKdOmHF+AToYWjj4WpaHzbHLxNrRS2iOL1
	 pTo/z70pajz1IeGsvRZhcMYBn1IbjER/duCiYXMEMhZ6ZSdXTP17AhzYjZttFYeC/eqdF
	 2blNmWDYtdQI+d111/05DV8oe1Ql4UvJoiQXr/OptC07xqL9seokZ7P3ky5IcEZwr+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb+XfsgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEAE606A6BF;
	Wed,  2 Dec 2026 22:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb+XfsgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F47D1F008A0;
	Wed,  2 Dec 2026 22:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251661;
	bh=aKwd2lakGOR8anohevj++ovsNiOuv0aGwbOIkLxy2vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nb+XfsgOzzljNs6zowPRFB9zGsQR0VBQ4VS7l6eCUsHYx7d3/Aa5DlvEN1UphrJJA
	 5ks7lqu3nKMAQFTgVmJ/1e25oz+GhgN+LLcpyQhNSjQzd79Cl6HGgfoJKM0zpv7B9W
	 tkQsBaJV5ILnMIJGrHdbbOkRma7Czn8NkFFqS0jsnYbJqiCner04HE9rVRohq7k6n6
	 gvpzi6jQsvNO6qlgd3kg2UKqZnrUL+EtspO1Fz/mJf0LB2DXbZPE3XKYvW/AF4341a
	 /SG2qaYd27GrUY4684epuvqzEcZMgrU0SoVfQPMsAMCrKqdISZdGHS8LurbHwfH09J
	 T6LBhxRZJJKnw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Amir Dahan <system64fumo@tuta.io>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	David Heidelberg <david@ixit.cz>,
	Paul Sajna <sajattack@postmarketos.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht
Subject: Re: [PATCH v2] arm64: dts: qcom: sdm845-lg-judyln: Drop qcom,te-source property
Date: Wed,  2 Dec 2026 16:47:19 -0600
Message-ID: <179625164015.296460.15955522628832910733.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-judyln-panel-glitch-fix-v2-1-f47fd12a04d9@postmarketos.org>
References: <20261127-judyln-panel-glitch-fix-v2-1-f47fd12a04d9@postmarketos.org>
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


On Fri, 27 Nov 2026 09:51:14 -0700, Paul Sajna wrote:
> It was introduced without proper verification, and causes
> graphical glitches on the display.
> 
> The default value of mdp_vsync_p is correct.
> 
> Fixes: c6c66aa3ef33 ("arm64: dts: qcom: sdm845-lg-judyln: Add display panel")
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sdm845-lg-judyln: Drop qcom,te-source property
      commit: 8b9ed8e58dd61600a1a3fe1adaea9095dd0d2339

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
