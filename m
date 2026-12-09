Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917114;
	b=aIO5RQyzd0VqWB7dW/W+b1abDXycSdgk36+ecVEirrkcTz7r9evjG+dMrxK4skEjFbk1
	 4Xmh92AXnGJ6eJYwYrsBtVNYFIG5ZyIaD6gOgr6wcDgwlmnGhLKiWvBRv3tgt59SYC+tW
	 EpEYZBqEwJK0Qw3dXKRZnrI0dzLaZDymiMdsuLz6jtrwoJnRneLy2qPk7Mr9ovG8nMQud
	 zWTrGcq+MGaHHhvtKDgkuSCd2NSO0FUTeaJ+byGZKCAFEPADZMmMx9gJhP93RdygJW2ll
	 IGxn1A+/itWOdlYCi5w4zIqxaZq9OB/D1xYwAimXyd3aYWGvpMNHULx7QHlGpi/Xzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917114;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IxaxzndXkwFUIWpYTME3RcQzLdEJx51z6aGCbSl2d3A=;
	b=TlWPlSY3QCQTpUnSKxO8RJta6oz9Q7fDb3Q7JtjyhaDJXxc3F1Y8z/sho1+ngnZdbwE4
	 7uYYKwGT666lLLuxUxNGRti3bp02cROnvZrcQ5FZ9L6W8QdN3s4SOd0+2tosTlI0xnyJi
	 OZ5JMs/T53zLwFj/7TgsSQxpFo/dDk4xdOOJ3dJ1qW9sBKegsCeeYSfnJWIpvd/wkM73j
	 oT69Q0lmvIMnCtHwl8lBLVCzD+LkgzyVdAWwn3zqq7ZZGRtChPht3lhlfeuG8bSe5fTnb
	 TfVal3sNNzYDpypHGTGm1iDzJTtjHuAyhpDoo+Af9OtbTaQj/Z+rBcRgIHw2FYh9DXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEOBt6lk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2A5606A31D;
	Thu, 10 Dec 2026 15:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEOBt6lk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4051F0092B;
	Thu, 10 Dec 2026 15:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917114;
	bh=IxaxzndXkwFUIWpYTME3RcQzLdEJx51z6aGCbSl2d3A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NEOBt6lkLQwtHmdSjzmsTKRSVw9iLQk/H1yNTcpcrvlXot3yVeWbYeIJVCxpJZZ/d
	 u9LUQkopLHqA1G3ul8zvApnm2GQ9aaBGXF2bWHazpJKoEZXrzu2YRKSSQq2z+kmdG5
	 EjptpzstcC+KmRsEFFqDLCblVKFxDtsfB4il/oUOFR7BexkMjwY6kwTWG93/47Xf+1
	 maB+WF5S7GdNTBMsOEmrBZ7FA0HZsbJAJAAGQWa73wDp8KDVFpwRZ5KxWlHzRglAPw
	 I0wBPqbcMpvqBcAtf79dYVX+fHTgHtmz/UAy4WESZ4Ms5Z3bTaWjOnbqDiOtY5nlYm
	 ponX95WO15lEg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Luca Weiss <luca.weiss@fairphone.com>, 
 Jorijn van der Graaf <jorijnvdgraaf@catcrafts.net>, 
 Val Packett <val@packett.cool>, Federico Amedeo Izzo <federico@izzo.pro>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht
In-Reply-To: <20261016120000.aw88261-trigger-v2-1-tvlad744@gmail.com>
References: <20261016120000.aw88261-trigger-v2-1-tvlad744@gmail.com>
Subject: Re: [PATCH v2] ASoC: codecs: aw88261: complete the start at
 trigger time
Message-Id: <179685900079.65207.10591789349078820177.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:30:00 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ieH/z/aIuFasvpURrZY1sDGp/LyRdzti3afVS8mpZ3c=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKljpfyfV/m+cdAU+PAXTm72v+63L7pj3v9MpbMErE8V
 f9L1XJeRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZyNovhv3eryIkKOfG9kzkr
 TDbnrzm8bF4u1/LgrOOztz4K3F24TIvhf1HfUvf/WacvrJ2Wcs8heM/f785n7pyKOqbAz2P4dFP
 TYgYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 17 Oct 2026 13:00:40 +0300, Vladyslav Tymoshchuk wrote:
> ASoC: codecs: aw88261: complete the start at trigger time

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: aw88261: complete the start at trigger time
      https://git.kernel.org/broonie/sound/c/8b9cb258abf6

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

