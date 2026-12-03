Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269746;
	b=ICzFZC7jmYfiYQDUxd8mKOfmb3p0QfZXOYrmkio1avhPCFqI6WNRM43Byd9jHKPdwhh+
	 jj4jRJIEG1r9T59ptz5NiEib/U7qpm45L+irc1OwmQW3HrzlAK9LAddd9aT3vvyCgeQA5
	 pLIcv03QYmLo3UD0+WO8QBkjbtKUlxk1y/+Ocv3z1zz3YtRGGTWJO+9yz1buuNZZ1NI0p
	 EFcnlzbWsdWkyGfN4L+LcBpLrena8HFc5TIRV6XVyI8Y+umy3I8mOa2zeO/MnPfxfxNYK
	 1Po3aLujuTrLKO8cNody9N8PfMPuQAvhNtG83sDbH6Em5WeFoz4SAH152SdROh+uiNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s6pSj1Iuwakj98LP+4OafeMIRQqeCONYdCgBUb8NRcY=;
	b=ln2jR52hgf2HW+rjilgniAa+72Uihl17PSsFUQYyRbiS6QfV1Y5HciVct1DfPQ1OW98v
	 wqbEVHV48v9ZY6wAVLxbS4VDwqmTp4kck85e2VPbBlWUDCCoiHTIZi0qUCE0eL1vdwuKT
	 g30bC0EO/TFmE+xxWGetcaY5vPH1wf722OJf8AeifRkubdWK49HzB84WL/RSYybTPBU36
	 Ef1KjLecpQqNjScgObB9enzgrztLRlUtfV6byk8r6Qu/8soZ3xTzOWXnd1YcTgj2m0ko/
	 8xqeCCqFT2yTz5WAzH1K1EREOmRD2udcSFc00y3Ye65pv6u7z/Ji8ZEZUiW/GoFmAPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBbhEnsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE360606A69C;
	Thu,  3 Dec 2026 03:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBbhEnsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16561F00898;
	Thu,  3 Dec 2026 03:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269746;
	bh=s6pSj1Iuwakj98LP+4OafeMIRQqeCONYdCgBUb8NRcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aBbhEnsCZ/iM2HyKdWDfzEWMv8c1+YGu3nqhIjFub0TEgH0bDk+HIA5Dl39wutm3G
	 cMv28Gzb3ivw+ECHHDrwNo1043dJ2L4RMa4H/cWlwTEuVnO05yC90pkFqbbs3zhkoG
	 2RgiC58e2kxDNEEaw0etttTEF4QSVKbJG6yDrlUPzvn3cwTlZ/BBao0aieXpQHq9Dx
	 zzi/K4AvoOLcnscoySVm4vHDXSNsnLe0IdEce116NRxDL0B6v7CsB9Mahmtf3UZBEU
	 f755MtFXrsxJz3TR99TvgLfu9td2+fcnYwfs5Lvh85+OOIlr/rzRpA4olxxXHQcIhC
	 qQeBcS0g6aafg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Richard Acayan <mailingradian@gmail.com>
Cc: phone-devel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] ADSP for SDM670 and sound on Google Pixel 3a
Date: Wed,  2 Dec 2026 21:48:35 -0600
Message-ID: <179626972546.564856.6822635364553065053.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124015611.187024-1-mailingradian@gmail.com>
References: <20261124015611.187024-1-mailingradian@gmail.com>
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


On Mon, 23 Nov 2026 20:56:06 -0500, Richard Acayan wrote:
> This series adds a user for the SDM660 sound support code [1]. It also
> adds the ADSP remoteproc for SDM670.
> 
> [1] https://lore.kernel.org/r/20260730174353.108023-1-mailingradian@gmail.com
> 
> Changes since v3 (https://lore.kernel.org/r/20261107022453.159341-1-mailingradian@gmail.com):
> - remove sound-name-prefix (3-5/5)
> - add newline before status (3/5)
> - add review tags (3/5)
> - drop applied patches (previously 1-4/9)
> 
> [...]

Applied, thanks!

[1/5] arm64: dts: qcom: sdm670: add adsp
      commit: 2334f8419168336614b03c2279639614e5e94fb1
[2/5] arm64: dts: qcom: sdm670-google: enable adsp
      commit: 25e3e24ae3b02e1543981474a3387a987bdd0687
[3/5] arm64: dts: qcom: pm660l: add analog audio codec
      commit: ea7d19685166c74b08e1a990ad63f1c2eb18eef8
[4/5] arm64: dts: qcom: sdm670: add digital audio codec
      commit: f1c870040c17eaf67b34243c1b4863feee02bb60
[5/5] arm64: dts: qcom: sdm670-google: add sound card
      commit: 32cc7f38df582e528796de641753e001be75d880

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
