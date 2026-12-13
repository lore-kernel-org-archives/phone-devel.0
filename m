Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178502;
	b=JrpVoZ10euRZVAomMnAhh7wcnpOFfaVLMgF0YN0LQ24EcfDxvitCf0DJUSvBM42kcRbl
	 Y+PtB5KxFGDXr67qUyRgRWO6EymvPBSQHgwIy5xidmK70XGJjUNtcRa3/CtCCpSZMhQ5m
	 lckq6yol07sI0EJpg4n54DwpLttkDnzqObkb7qqO94+YNs+8h+NcH2iqPyhSTffgkmPWd
	 k1XFPm50pqC0HzOtcPaEsw8wXTqvGlH89VSr2gBrvPxXYp48wdTks8pt1lT97+C9V3qm9
	 X34pqECCLyVYBeOFwb2NgbvXZGHYacMwzcRuSgX/0C0RF3R0uC55avnXudXgZyyb/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HDMCuGkkbrcxk380NCX6Sep+AempVr+P4FxcQb9Zgpk=;
	b=botzWU1IkSjxB6Ico5+ZGz1CFOHjjgCV35lXsw7J73IupnjBOScgjDRK8G+IqgFHTjrx
	 tKnPdoGvneKb4Y/ixtH5icDxAjEItDxjdiajjHqro5Zy5RX4znpii+P4NILEJZ58CkkCM
	 dc4YdQC5pHKFVJag/USIQrb7GbMtqYQyDOC5SanfmKG/tPqvpY2OTrGz8Tq8PrAkdJViL
	 slHbXIOWyZXlXvh7bSOAGPagDq2tTwG326UW8lhhNxc2w9ckPkMdW1IlXUZs/tL1ifqTm
	 OeI6HXjHKFtP2uwaZgUpIaIj1KRw9jeXTs54pRer4jENURmG+Skyi423AyGt71UrAPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQdh6ELf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3A2606A32F;
	Sun, 13 Dec 2026 16:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQdh6ELf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5742B1F01567;
	Sun, 13 Dec 2026 16:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178502;
	bh=HDMCuGkkbrcxk380NCX6Sep+AempVr+P4FxcQb9Zgpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jQdh6ELf0mHvz/6ZmGYrdISjV5y+irhYASp0VFcVFogCL1WF9GxOMEpkOamMbtCXh
	 M/K3/1ggx3co2xhiAXVR4+dsrcxSr4kqpTw2gcsppfWYKYOMwuY/l6oDhSK3yMetRy
	 UmpqNQkSPP7i3AJtlnlZmLj5nA56chvXvVrXVnfzTRd5X/D67RzrU5WIJypcxWItGT
	 XuGMH3oflavp8rr+yC9vZYNeeeOCbnBg8qCepV0bY2YYwwtKPW6EtRk/pM8KsDLJfP
	 HHPzXn0CuRovOQT/D5WkFrGu8Cqtmcd2TxTbtVpzb6VhrU2+b9LMzE5ahmJWpXWART
	 B8ylXY71PfwmQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 0/3] arm64: dts: qcom: sdm630-sony-nile: A few fixes
Date: Sun, 13 Dec 2026 10:14:36 -0600
Message-ID: <179717849272.1234987.3955733361446988045.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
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


On Mon, 07 Dec 2026 10:08:22 +0300, Alexey Minnekhanov wrote:
> 3 independent but distinct device tree fixes for the Sony Xperia Nile
> family (sdm630-sony-nile and related boards):
> 
> 1. Set pin properties for the volume down key, which was missing a
>    pinctrl description.
> 2. Fix the touchscreen interrupt flags. The 0x2008 value looks like
>    a downstream copy-paste.
> 3. Add the missing SD card detect GPIO.
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: qcom: sdm630-sony-nile: Set pin properties for volume down
      commit: 66a78925c9f8de4a6350a859baef7918da2f69fe
[2/3] arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen interrupt flags
      commit: 55a5eb8d1a5fdad6ca971e505ccb4e59060c783f
[3/3] arm64: dts: qcom: sdm630-sony-nile: Add missing SD card detect GPIO
      commit: 90a44fb36062b767370792952417b1bf5ba729dd

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
