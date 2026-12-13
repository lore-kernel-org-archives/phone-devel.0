Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179151;
	b=GMFj1pYcWSf2018nbZAfudUuKY79tXA3HlGEKAva5PwnIxPxMMWEadrFDLcb55Ot2IYW
	 a7z5hb3hboog5orXoO7Kv760h2WtfNaMH3P94z2JRRmaal2fUSQKUg8pSJ7cXARmuRBxp
	 mSuNaVCYGUmhz9csKCZ2Xgj+HrDYP3DSASlSYwIC/alEr2D7dkNQmUNVe/6b5R8X/8gse
	 izNJ5bA/jNLD8v9wR9pgG8s5wAGJiuYIHhpBBZvlYc6O/i4DGC6RL91xlnwFNQ0KtldEM
	 JVLEwYsnRzmHFqPWY9AJXo2DxykemUxeAyqWlfErHejjwuVmS6tRFYTmLj5adAKUaZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w7Y0qV6G6FoK7Pza++8UfT6biMzpm2Vj/CYOis90/TA=;
	b=LmSh3JavHRsuJ9vZ+YOqG786ocT8iepRxBbdnZr3x0NaXz2eo957EOyFJk0WdHro0vbs
	 Uy/MiM4d9ikaz9/Gp0cpfaTAgwPU81Q74ayTUNsHf1aIzE+k86uWo0NMVQI5IUbBsZ44g
	 FF+vAJF6RrnLyuldkJtleFMUFQ8J/5Q+H7ZcQjOeqHcJHhqhJpK5OOhyWs2iyCuRhD6Mj
	 ue+3c4qvXGdL1Kmm0dJh15ldwQcxKA8OmrIdFJE9p3Mri+opa7K/4kBz5FlCAAXhPNnTL
	 sspIWxa8vJErnNFtPTwS/8IEP3ZQu4tXbxUN8QRFYLU/Yxe7KUF2wFLM+sq2rMxgY4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE5Z36kL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5943C606A31D;
	Sun, 13 Dec 2026 16:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE5Z36kL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C901F00936;
	Sun, 13 Dec 2026 16:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179150;
	bh=w7Y0qV6G6FoK7Pza++8UfT6biMzpm2Vj/CYOis90/TA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nE5Z36kLNJLwzYE3ij2sCAUj+nMUDVTgcizBngViKvwj3McyZ1dzDPTsaBWvKci6c
	 opFzp8lDLq0XyCWY5EE5z99AQ5zhsVDghuLkQ5OgOZC8I8YhWtMOC+nxv68fAoTkn0
	 MrQ2jTf6Ass5lGLlQjrZaj4ceGKy1r8Tcj25QgA9dpVbnG9hobhrRZ8tfaHGAjtudL
	 XyATokk7rS/QMjm7EwpYBuJ6nJmzPNtorquAs5vTLjHVcNGF7b5DI0RnHUKBz/xVkJ
	 WC72eh82gUORvbS6nNRDdFlxROddKgqS7eHf/tFbxEG50lF9v1Osiw+/nOqBfw0Qze
	 HvOygyc1md77w==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Link fuel gauge to a charger and resolve default defconfig dependencies
Date: Sun, 13 Dec 2026 10:25:43 -0600
Message-ID: <179717914061.1271300.4549955562358613833.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
References: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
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


On Sun, 13 Dec 2026 14:23:35 +0100, David Heidelberg wrote:
> This patchset will leave us with fuel gauge, charger and RRADC properly
> loaded at the boot time, without need of custom (downstream)
> sdm845.config.

Applied, thanks!

[1/3] arm64: defconfig: Move bq27xxx into a module
      commit: b0dac17963930306a441d3897710bf0646516c6a
[2/3] arm64: defconfig: Add modules for Qualcomm charger and RRADC
      commit: 03074d04ddebcff4b0f2a78f8b135dbfbcc54bcf
[3/3] arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to charger
      commit: a662544ec8fa4f40f98d1702a5b2443c1bb37ac2

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
