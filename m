Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267042;
	b=NlRoTRhcQPcM+7ncldTEUBRJ4L/pFg1TtOqWU2DQdKFRQua/lDZX4g/DR/HtCR6kzZY3
	 LzHV5R8sElfOPNKadiiIR5WTh3AqAXTdfkCxC/VRljWW3WOLZn2kADwgKw+TJmBp54FAz
	 LAQz4bsOG8Ev/WgZI6nYBd25vax+WXOQagkMsLozvljI4fPFR9hqTRcNEoLO76CPayBuH
	 ITsksiH08dZO+eKB1uZPIOJlo3f1SkOsz4YkXv1guVixeeAn6cwSEY1WTK9eZbhtFy9HD
	 jiv0EFW0vVC6QUfs4+fLs7VdXAyFbqMTiOr9nXWFOUIcFOgpXzkhV02RUmiosIwtdMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X3lbVHu61eg5JujF3Mcym0p52EH+uvOwsWTj7ghk1K4=;
	b=QTePyQgqOwhtJSJuiHu48etzoeB0W+qN0DZN3oZ1Gzsvi5+5i0Swkf2AN8zjYcNMLxIf
	 krFE3htoJA5r0Q7ot76XmTeZKyyhqaCcut5+hNIDT/8AIwqiOfZuVzpQysn1FxJAtY4gs
	 bvyEUbPJ0JO9B4txUKGnodoOTSz0zoxXLY7Ix3wSVM3k2k5OtGfnGd4UgP5WxwEzYG/k4
	 BG/Gp+mLVSNNaeidViDNLN2X1B4cQg0pqRP5kDTjdmgGE8vQDAnVv5Gcb/Ydn/CvGPq/x
	 8rGwJQ4ZRWhrMvbWmFVxSW+j3upB/r2WypDdyTupYWlinFhNsjbzQEV5L2kpf7cOFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYVgeM9D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EDE606A69B;
	Thu,  3 Dec 2026 03:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYVgeM9D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80911F0089C;
	Thu,  3 Dec 2026 03:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267041;
	bh=X3lbVHu61eg5JujF3Mcym0p52EH+uvOwsWTj7ghk1K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YYVgeM9DZ4LVSYNE9PDEocZOB7wTpBvjD3ee5tTHnoQO0Vre05czaU5JUjpEQDFRC
	 BpTEHJlW9slH+A8xOGjJAH5z8dUvSVVXCPHhrKKIW6QhbbPw81WNQobg1ttuOCUsZ9
	 Rv0LPgVrrtZ3si2THA9DObjc/h0tZkr8Ehwb4oHOvEGyr1qQe951NADaNITqcArIAC
	 Hfvnbm1jwT/sOIviFS+ko6Go0etr+KDGkNoxLX/7sBDIZtBi97NtKd41AH7Bhi6mDI
	 cEdUlOVYZtmKV9sSTm60JQYEtQiWjwpEGb75jdrHlDihqojB1ZKzNmWHmB1Ao4ch1c
	 XaPCaTGLdPUAw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Petr Hodina <petr.hodina@protonmail.com>,
	Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v11 0/2] Add initial dual front camera and rear flash support for Pixel 3 / 3 XL
Date: Wed,  2 Dec 2026 21:03:36 -0600
Message-ID: <179626703015.392760.8154667599231760421.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-pixel3-camera-v11-0-d00195d180dc@ixit.cz>
References: <20261123-pixel3-camera-v11-0-d00195d180dc@ixit.cz>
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


On Mon, 23 Nov 2026 14:28:09 +0100, David Heidelberg wrote:
> Describe the dual front-facing IMX355 sensors (standard and wide)
> and enable the PMI8998 flash LED with hardware-accurate limits.
> 
> This brings up the basic camera topology and flash support in DT.

Applied, thanks!

[1/2] arm64: dts: qcom: sdm845-google: Add dual front IMX355 cameras
      commit: 6fc94653297180fd16e1950007b77f01e7669063
[2/2] arm64: dts: qcom: sdm845-google: Enable PMI8998 camera flash LEDs
      commit: 8137059c4c71e8ec358cca8cb764c025784776e0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
