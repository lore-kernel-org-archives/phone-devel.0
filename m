Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249170;
	b=hWhq/vD8IoPx+86l0vz7tQQ4+8ZjHZK8uoSm9RggqKoJ/ZbZ8PxXiRgrk+eps+zltomw
	 NI134Ehpzz0eCC11w20yGDKc27ZV+MXkBniLJcs24ismmgG5aD4unMATI/BhWvPBGM1pZ
	 KftRVeeK4F7IXzV0Z2NJVG5zR+FMAQmkoGEZgVYKlCqB3vg+jlEKT36m2nuetZLkF5HCz
	 5L79lhHMKqyD6/o6WlqK4vUboMEqCbXORQ5F0eljIpiUv6IaSExqwJO/xV9A2uPFOYj/B
	 8BV/sfd81DK6x4PmvunQZrm9I/yW30ekPPm8zPDzh9c+2VwZnVfhhFjHY7h9GOSPrdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a5m7T69XtGS0Bxn8GIN3IW5CZmWfAlYW1Y3g1VJT6Jk=;
	b=fLoY/H5QrxB65l3jJV5HtYMpW1SceVzNdvUlVRLSM2nwQ88W9TdMHx1rlRIX/hUNMUFb
	 3GBtJPVVI2btqtdITw1O+8ny6kGlsIAHqSOhKuWnvoZoMnRulcLe6R8v+NUjjsc5uj7Ts
	 CCRIZCtVbsCl6eJXInW1nkY+86rYfYsnNiROpTME4f/JoS8UtGf1PCSthuZLz651ZFBkX
	 Sr9g1QcmursMcRfx+MkUBIxeLqt5lUu5aVuYGZBQb6l4Hkvh44g3UlU1ysqVCebGnX51F
	 J8c5gBoxL6b4mNJMLQHUZSKe5HhLHLMiDCPh2klQ44/ZYtIpJ5ixamb26KnqsJDBs9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5Vj0FKn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6759E606A692;
	Wed,  2 Dec 2026 22:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5Vj0FKn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B031F00893;
	Wed,  2 Dec 2026 22:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249170;
	bh=a5m7T69XtGS0Bxn8GIN3IW5CZmWfAlYW1Y3g1VJT6Jk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q5Vj0FKnUhJk8UyJs3edD3GxavjXhpJ393IfbjtQ+JTUu9fFkE/jJtcYvLi1vDgep
	 ANZO8RfJIujOA2s8nurpiDEqkpwnj3ydLjjQzish3kITrSekeWPZrW3eF3+r6YBxOx
	 J91IESO8Tjv2nDd8KeIPgWxzGCAJo70i+7AzPwss8LiBBn45LURDOlENYfS8dyecnV
	 JY19jZ4/xtMFq1/c/abysH0ZrPvEfAvTIoW/xzwsj+ouDOs/P9P7QYDlw9cJOI9NmW
	 RIHVAlgGaLSzkAWBTn+VcLEd8Qp56Prp5HYvfc3zTB5mh/5YVk4nTawneZYvGJ/ZJQ
	 faInH3e67LKOA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Luca Weiss <luca.weiss@fairphone.com>
Cc: ~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks
Date: Wed,  2 Dec 2026 16:05:54 -0600
Message-ID: <179624915618.215017.12342934669232166338.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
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


On Tue, 01 Dec 2026 12:09:56 +0100, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Found by manual code review. Since in the current camss driver both
> clocks get the same rate set, I don't expect any changes in behavior.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks
      commit: 50a4a952f88c2cfaf4d7c91169f834784f62bd98

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
