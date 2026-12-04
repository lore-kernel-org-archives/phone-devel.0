Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427423;
	b=ay9P1M2zBKqASdTuEVsvXXc6ETOkDwgzaT4kDEXZkRwrmQyufv+CGxRSSOF+PghnyoHd
	 MyJeWY4GpXXne7U9M/6EgEW2oWs/nn1dSf9ktCHvhVjb5fMAc6Y8iSabhkHjpgjOQ5jdK
	 WJkeG6H/rczmeKkm8HR3Lo7S3thjev5aZOSNXdCtkxlIjUU8VcEfhEdR6R0aLOP1nWtz7
	 7TtLXt/xP2ccBy+ZUA49hvuQyJjwaf4wW7xHW2Osx8LGdHOkyFOQWCoRT0kTm97cb8bhQ
	 zmoBO6mGV9NLYptPMtzTIn5ZJ1zMDtZf18pxS2nTi+Oi/0d0aPr/x5vf6uL8xiLExkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gU1BbxpvrGqsBReoPMPGEcAdm+Nf3eRczzxmUJ2D5Q0=;
	b=PdwmWmybOTKb8dJBoG2Txi6rYRcj2dEOQl/GZVOH0IFvXe6yTejpIDtsjMQgFN7+0Gxn
	 NBStA6HrQQDR8aQmSSTKJONhQvCJ3a/KEtH7Ah5zhbOxOCiqUMZuPOQ/wi6yelt21EigM
	 DYoDOHzF98G1gPOuZ+WCotS7ww9XSzeSajEbZBwQdnXle+DQ405vbyHC1aPB3yN7zwBxb
	 pLK1xqJ85T5PMII2FUVShwby8KApaQkKuBqeVp6SsTBEzVRlwyQ1hsf0WOlUe51cd7upl
	 vPq2dgzmFSzwcPlJnmCFoOEq4LD/100HSQY9hI4ZShuExzfQruobTeQhz52uw8GER+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMHaNT+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B444260A261C;
	Fri,  4 Dec 2026 23:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMHaNT+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777581F00A13;
	Fri,  4 Dec 2026 23:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427423;
	bh=gU1BbxpvrGqsBReoPMPGEcAdm+Nf3eRczzxmUJ2D5Q0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMHaNT+mVdhSqvWJNMcjyxX0qv03jLYxmoNGnqGckTLpy/bO/j4/Zx4aJDi9zS2gz
	 92nHzGtFLiOYOKgjSBGfalxO07O9EU5NSYSL1DEy7nuCZ1QQqfJmehd3Jf4Swq3lDu
	 2M+Ucin0X4kZ6P8aNbYqshgH/Bsl3F4nqXpXrmd8jUoJ++RJAFOxXt0UcWD6Yc7Vj3
	 TF1pRvcmWgLGSN0MDNgf8VBjODwNxJ7rb5l+u11Jk+wf2McFTDHhbodWu6c/u7l9SA
	 /V9ql7U8muYDQ5jtAwb5iNh98YgzvNO5QXMAA5r6T6wSsc9PJ16s9EXnqRyK8jmfoM
	 V3iwJmPT5Yjfw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Luca Weiss <luca.weiss@fairphone.com>
Cc: ~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sm7225-fairphone-fp4: Add parent supply for regulators
Date: Fri,  4 Dec 2026 17:36:21 -0600
Message-ID: <179642739279.1649732.1191198501082884257.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117-fp4-regulator-supply-v2-1-d6585849821c@fairphone.com>
References: <20261117-fp4-regulator-supply-v2-1-d6585849821c@fairphone.com>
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


On Tue, 17 Nov 2026 12:09:29 +0100, Luca Weiss wrote:
> Add the vdd-*-supply properties to the rpmh-regulators nodes, so that
> the parent regulators can be enabled when needed.
> 
> While not strictly necessary - I was told the RPMh is handling enabling
> the parents - this adds the hierarchy to regulator_summary and not
> parent them to regulator-dummy and really ensuring they're on when they
> should be on.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm7225-fairphone-fp4: Add parent supply for regulators
      commit: 4ef525df5e71eb13f87bbea1591ff26c4365b9c0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
