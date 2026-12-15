Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297321;
	b=GUFHZpv+16RCgUHUjb4UqVXHsnz6qSigO09yKNfhg0nAOtdPoE65HuQlFfTs8rViBbpb
	 Oe1zxdtCwi/5Lw4Ta27oBwECq7k5T4AOMHVxnAWAiIgV3FZLHd1MwEBXhQGbiCef2M/kd
	 HzKN6SpSwESHiLICAdwxHjHsOLna9Pg8Qa88j+INIHnQRMoKJOjVqlItNe1RJ+y65ymnP
	 0X7Rqz08KpeyNW7Zl0z+wOzqaMgYUehTWqU9q75aDVzKKntwNLX9w2IICaD1jZjC8zCGc
	 hBxJDripn9+jdAGZjor//SQHx4RLaGghFAKs0DaRlaPk5A12ag/G4HETLhNW/uMxeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LbYXOHGAdshBU4X4xYQehLDBtjowle5G68ZKQSOspvs=;
	b=YULHIlbp8MLqib5EBQF/pUGVET4/T1LRLndNRux4SJ3dkQhPLhbEMP1pKpjn5OotLq7R
	 8YeQLf0LPTl5ScKXOWHmclJ881UQDz4efNxIiaTKW+H+tIF+ICEWWvwIMs0xb9o/Mj9rn
	 5RIIhkKY4coaq3xcDjPjjjTzFEaoJtIo1a3IsNOCE+9ojBogzyupwOeUu7lvjJvaoJkxf
	 tEFbR124i4P7jrnf4Jc2iq9aEXx4hIwY68St4vicVLIb2R1CPHGK9BjGMsJXWmqWBwYHv
	 fhOCRb3dkP7fTE7nsY/mdaecdwhEyMEASrNb3NJQsDbU8wNV/MjWr8A/6RJS1Z8hUUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=le4DPbIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C676606A31D;
	Tue, 15 Dec 2026 01:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=le4DPbIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924F21F00936;
	Tue, 15 Dec 2026 01:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297321;
	bh=LbYXOHGAdshBU4X4xYQehLDBtjowle5G68ZKQSOspvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=le4DPbIeHM3mPqaGPYmA9yzLt0mdk4ttHguox0oQblZlA4yvHpEv04+494WJOLJSJ
	 WIfGr8A6qwrZbdLevQxNBhH5s+OH8omh8Mnk8g5QsdVZE5STKfP6qO/jt2pqVcZoNh
	 2DQuvX0Mw6K/JVd8JT/Zk2xTtsGfSdvWc6h/zbL1/Zq013yBKxjG9H4Y2sk0JPX7Ue
	 9odFpVHHf17D6AaNiWpjonlv9FVClTGhQW1VzhFPvePhmUVoAMfeXhHrdqEJUnHSNH
	 LQWRtLqRh/WKjz6+3QBXy+mXVirXseHlGVRZkw1M4H49C+ENm0rGZeYAadiqp3GlnF
	 VYugN4J1tfyHg==
Message-ID: <sashiko-outbox-269747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] crypto: qce: Isolate the CCM DMA result buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-6-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-6-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 01:15:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] crypto: qce: commit message misstates CCM decrypt DMA result
  length
- [Low] crypto: qce: missing Fixes trailer for ccmresult_buf DMA
  isolation fix
--

commit c9a5983db2e4e148bbae378420cedb1b99c05923
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

> crypto: qce: Isolate the CCM DMA result buffer
>
> The CCM result buffer is embedded in the request context and can share
> cache lines with CPU-written metadata. Updating those fields while the
> device owns the DMA result can dirty a shared boundary cache line.
> Unmapping the result on a non-coherent system can then write stale CPU
> bytes over the authentication tag.
>
> Align the result buffer to CRYPTO_DMA_ALIGN and pad its storage so that
> adjacent fields cannot share its cache lines. Keep the programmed DMA
> length unchanged: a burst for encryption and authsize for decryption.

[Severity: Low]
Is the commit message accurate about the CCM decryption DMA length?

At this commit, qce_aead_prepare_ccm_result_buf() always maps
rctx->result_sg with QCE_BAM_BURST_SIZE for both encryption and
out-of-place decryption, and in-place decryption does not map
ccmresult_buf at all.  Sizing the CCM decryption result DMA to
ctx->authsize is only introduced later in this series by commit
"crypto: qce: Size CCM decrypt output DMA for the tag length".

> The bounded-input candidate reproduced poisoned leading tag bytes on
> QCS9100. This isolation change passed all eight full automatic selftests
> on clean QCS9100 and Kaanapali builds. Place it before introducing the
> new metadata updates after mapping the result.
>
> Link: https://lore.kernel.org/all/sashiko-outbox-259611@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-259665@kernel.org/
>
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

[Severity: Low]
This fixes a pre-existing DMA cache-line sharing bug for ccmresult_buf
in struct qce_aead_reqctx.  Should this include:

  Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-codex-qce-=
dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com?part=3D6
