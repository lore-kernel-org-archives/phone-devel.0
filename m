Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093685;
	b=Hx5H04Z5ihd0i6oF1e+pI9IXWbPX6NpQ0FeD1mN53RSfofBBkGh2tCEOjS//YO7cPBdc
	 0cHg1Nr6Wb4Ij40i+2b2GeG15dT7oTDZE0PlNNYxBZtpXkBXOaaOHc/bz9K/+kzJjwjwo
	 4yBUCa2Y5JRHJhTbTXXv8VYi5OD7LeLRubhzpqPV/xvmYEjJva9dPZ6dwyjgoBuSf/d08
	 3quh0xY88q4gmtjb/yE4Au65jZWlylUy+HaSp+LkUEN/POeTdz0QhxKyEpb3hDK3jlVD1
	 DU5DVf324z0v+7wOi5JHgLWCEHLsNW0jqSLS8Lu+A4qUhOwlMMgKshxiutoCWuN3nug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093685;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fhzjAbNqEh+kuPw7S+1jJ8O5fp2Z+pGKQWdj/G6mtIs=;
	b=1zZL2EG9meOLaHT4xTAel9JOEt4FvA1HpSMx2PgvHe/onGOWMCvkyfSncY2KMDp8/FH6
	 nQg/zrnpHku3R2Wr5Lpu3z6GDHYqWlFNP5GH1Mh4hkcfJ5INzFg6Zb6+Vq9pa5H+pTfB9
	 ohVXa0SMgi1W1ua/alRVMRYvMUjQE+0/bnATGX2HHoa5sGvu9ZCQgpQQN95DKwOEA2jjC
	 mVQ/pdG7n7XIJv1I2sdHqAliBeOIibsmVCWmL/1iklBF1AfHFacJLXT+XNujCex2GBFf1
	 4GEbKq5We17AuYfql1ImO1Phd3v8n/XjjFCv/isYNBKDX5bH/1foIpftinxesPOOj6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Wtxm6wzx;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1468606A31A;
	Sat, 12 Dec 2026 16:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1468606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=Wtxm6wzx
Received: from [IPV6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9] (unknown [IPv6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 374EB53401DF;
	Sat, 12 Dec 2026 17:41:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797093682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=fhzjAbNqEh+kuPw7S+1jJ8O5fp2Z+pGKQWdj/G6mtIs=;
	b=Wtxm6wzxAgaXq3Ce2XFJsY1YLLdmP0X/AyAv3lCbxb7Ibzu0BGLWaVI4Qx3uy0E0ecbVFq
	nXz7KZGXdmrTNjVQqkjgfPBdtveIIP9nttz+K75vHFwNTUQTVl23MSAGyyoP53qpLf1Jgy
	DaPSDDZU15Kvw9lQ888irTcnu5Cyp0Q=
Message-ID: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Date: Sat, 12 Dec 2026 17:41:21 +0100
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 05/11/2026 16:08, Loic Poulain wrote:
> The VFE write masters are programmed with a single base address per
> plane and then write the whole plane from there. video_buf_init() took
> that address from sg_dma_address() of the first scatterlist entry of a
> vb2_dma_sg buffer, which is only correct when the whole plane is mapped
> as one contiguous range in the device address space.
> 
> Neither the driver nor the hardware can handle a plane split across
> several DMA segments, so scatter-gather buffers were never really
> supported here. The issue stayed dormant because vb2_dma_sg gives no
> IOVA contiguity guarantee but still tries hard to keep the number of
> segments low, and with an IOMMU dma_map_sgtable() usually maps the
> whole table into a single IOVA range. The mapping therefore almost
> always came back contiguous in the device address space, so reading
> only the first entry happened to work.
> 
> Where that does not hold, the write master runs past the first segment
> and writes the rest of the frame into memory belonging to someone else.
> 
> This recently surfaced as patch proposals enforcing contiguity in
> camss itself, walking the scatterlist to verify that the DMA segments
> follow each other, which amounts to re-implementing what the dma-contig
> framework already provides.
> 
> Use vb2_dma_contig instead. It guarantees that each plane is mapped as
> a single contiguous range in the device address space, one IOVA range
> when an IOMMU is present, physically contiguous memory when there is
> none.
> 
> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video device nodes")
> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
> Link: https://lore.kernel.org/all/20261104202313.72494-2-allan@fatecpompeia.edu.br/
> ---
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Hi Loic,

I'm afraid this commit made a slideshow from imx519 and imx363 (downstream code, 
thou still, not shiny ccs driver yet :) ).

--- LLM measurement and reasoning below ---

   Why This Turns High-Res Cameras Into a Slideshow

   1. Uncached (MT_NORMAL_NC) DMA buffers instead of cached (MT_NORMAL) pages:
       • Previously, vb2_dma_sg allocated regular cacheable pages (alloc_pages + 
dma_map_sgtable) and mapped them cached to userspace
       (vm_map_pages), doing cache invalidation on dequeue 
(dma_sync_sgtable_for_cpu).
       • With vb2_dma_contig (and without q->allow_cache_hints = 1 / 
V4L2_MEMORY_FLAG_NON_COHERENT), vb2_dc_alloc()
       (drivers/media/common/videobuf2/videobuf2-dma-contig.c:191-208) defaults 
to coherent DMA allocations (dma_alloc_attrs()).
       • Because camss@acb3000 in arch/arm64/boot/dts/qcom/sdm845.dtsi:4441 is 
not dma-coherent, dma_mmap_attrs() → dma_pgprot()
       (kernel/dma/mapping.c:538-550) maps every CAMSS capture buffer to 
userspace as pgprot_dmacoherent() = MT_NORMAL_NC (non-
       cacheable).
   2. Direct CPU read benchmarks on /dev/video0 (vb2_dma_contig mmap) vs normal 
cached RAM:
       • Pixel 3 (14.53 MB buffer):
           • Sequential NEON memcpy: 57.55 ms (264.8 MB/s) vs 2.00 ms (7,635.9 
MB/s) → 28.8× slower
           • Scalar byte-loop (zlib.adler32, matching SwStatsCpu per-pixel 
reads): 1,228.93 ms vs 7.18 ms → 171.2× slower
       • OnePlus 6 (6.01 MB buffer):
	  • Sequential NEON memcpy: 24.26 ms (259.8 MB/s) vs 0.69 ms (9,133.3 MB/s) → 
35.2× slower

   3. Why libcamera's default GPU SoftISP (DebayerEGL) collapses while hardware 
is still delivering 25–30 fps:
       • CAMSS/VFE/CSID hardware IRQs confirm full sensor frame rates (vfe0 
delta=290, csid0 delta=155 in 5s on Pixel 3; vfe0 delta=144,
       csid0 delta=73 in 5s on OnePlus 6).
       • Instead, SWIspWorker is pegged at ~90–92% CPU even on a 2.65 GHz big 
core (cpu7), spending 120–288 ms/frame reading the
       uncached /dmabuf: directly in DebayerEGL (SwStatsCpu scalar Bayer reads + 
texture upload):
           • Pixel 3 imx363 (raw=4032x3024, 15.2 MB) with default DebayerEGL:
               • 3840x2400: 5.25 fps (21 frames in 4s, last_seq=92, 77% dropped)
               • 1920x1080 (same 4032x3024 raw): 7.25 fps (29 frames in 4s, 70% 
dropped)
               • 640x480 (raw=1920x1080, 2.6 MB): 20.8 fps (83 frames in 4s, 0% 
dropped)
           • OnePlus 6 imx376 (raw=2592x1940, 6.3 MB) with default DebayerEGL:
               • 2560x1600: 12.25 fps (49 frames in 4s, last_seq=99, 50% dropped)

       • A/B proof via LIBCAMERA_SOFTISP_MODE=cpu (DebayerCpu copies lines into 
cached lineBuffers_ via vector memcpy before running
       SwStatsCpu, avoiding the 171× scalar uncached penalty):
           • Pixel 3 imx363 (raw=4032x3024 → 1920x1080): jumps from 7.25 fps (29 
frames) → 28.25 fps (113 frames, 0 drops!)
	  • Pixel 3 imx363 (raw=4032x3024 → 3840x2400): doubles from 5.25 fps (21 
frames) → 10.25 fps (41 frames)
           • OnePlus 6 imx376 (raw=2592x1940 → 2560x1600): jumps from 12.25 fps 
(49 frames) → 21.75 fps (87 frames)


   Fix Direction

   • Short-term / kernel: Revert b54a4c8ebf61f (or check if q->allow_cache_hints 
= 1 + V4L2_MEMORY_FLAG_NON_COHERENT in libcamera can
   opt into vb2_dc_alloc_non_coherent() / dma_alloc_noncontiguous(), which gives 
both a single contiguous IOVA and cached CPU mappings
   with dma_sync_sgtable_for_cpu(), though libcamera also needs to request 
V4L2_MEMORY_FLAG_NON_COHERENT unless the driver/vb2 handles
   it).
