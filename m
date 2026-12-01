Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166421;
	b=Ycb92vhrOzqkMQvYd7rzY74q2NOOO3mgnj9NkWxfq1ss3c1RSgIXTzvNPzGSeZ/Fhg36
	 mOBsa2gTlc3wkI01osQRbar4DOOBNUIRjsRw0bl2yMheCfmSkoE/BvLywtaGid7ANMSyI
	 k6H942iViGHFrdjPGHSwQQhxMu//oh5VENFGs1R608V5bROQ5yW/eIhEEgwJUPcACBkvZ
	 1UfWhXxsSv/zyqJ5/cyJvBo29CGFD3pDB/ZyUDwPJGaAlyJxWT9lgS56QuxvIO42oH/ui
	 d+jcOb0T+gzqGOdStWohZ3czrwS5M5RYvS9tOAiO+sBN6+5hwXyI/+qYxh/cBgwBgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166421;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PdfRGkHXWf7qtTmKuZU28Z8MWJYu1SFuALxs2c1NNGY=;
	b=sxDx0/FUM0KUS3Q7FIoN9FMEZkaZ+LRpBFFPQ/36/DUBNQJmRvO1sZKEdW+pO3E5W6sN
	 NbA84P7AH70WLn9M/YAMDcC30EVccyJkQRXjN3mtbyqUDBAOqfXPK5kelAQmfRpxJvf2Q
	 CJF64BZkbVIpGpRrCeIahTl+Uslqzw3xDxhyKN3BeBh5n8y7l2Ztq5ijpVYMMSRugfVqM
	 kCei2JCNHrjykx5zcxJtFJ1HKez6Gj/a3eoKGh6avixCF9B9MYCvuYxM5Mcrz5Nk3fMGY
	 vQEh+0zytz+hrfsISprDCbt4lAFOSGmbgeSs1dnaZ6nYojDvJAvQT89Cz7Ym/SGgWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgCBnWuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1276C606A31A;
	Tue,  1 Dec 2026 23:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgCBnWuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3C21F000C1;
	Tue,  1 Dec 2026 23:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166420;
	bh=PdfRGkHXWf7qtTmKuZU28Z8MWJYu1SFuALxs2c1NNGY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MgCBnWuPzxcWanN+19N/y52mK9FXM7gu05BN7KtJqZuBgfAGdcyqaYYsu2oX2C+TT
	 bjZVyb4PodSqcGu/Qct7Zd60Hih64OanFKKwIi9BEzvGt31aOe35TIMFxninf6XyDN
	 C3k+ldqmjLsNLC7DyywX4bDD0YMnxPhl96u9M3m7SPe/5DFfQ/QCqi0ayVsN8YIIUr
	 v4fVpz9WEJabFudqlbwtKXehtx4cbLdqwDq/qrV9nCgfRcOdgPc6HxJANgjJpP8i3w
	 mZdl0WwP/KR+v07bMJmtX3HLt42SVvhfG++/5Rd+zfNtQtvYk2kH9SZIx7B59n52Lb
	 9QPJYUb1tCNnw==
Date: Tue, 1 Dec 2026 17:06:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, devicetree@vger.kernel.org,
	Simona Vetter <simona@ffwll.ch>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	freedreno@lists.freedesktop.org, Sean Paul <sean@poorly.run>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Dmitry Baryshkov <lumag@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: display/msm/gmu: Document Adreno 829
 GMU
Message-ID: <179616641742.476150.1552662662122209039.robh@kernel.org>
References: <20261120-molokai-a829-v2-0-c63c268d5ab3@yahoo.com>
 <20261120-molokai-a829-v2-1-c63c268d5ab3@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120-molokai-a829-v2-1-c63c268d5ab3@yahoo.com>


On Fri, 20 Nov 2026 21:22:37 +0530, Venkat Yadlapati wrote:
> The GMU of the Adreno 829 found on the Qualcomm Molokai (SM8845) SoC uses
> the same registers and clocks as the Adreno 840 one.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/display/msm/gmu.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

