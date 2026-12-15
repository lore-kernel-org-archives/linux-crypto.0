Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338264;
	b=4orzq7li/Tvz6w2QaGYecxoQtcil3sjHo4K+1SMsII9cc3dqBfHlyt+EggU3dxRrhK0E
	 2BdzkG0iR8bSopioQYlwLSy3sBP/kZcJaNOx2ILp7ybkbzyAaQ8+cJRLOQzgB7kC1jiuc
	 h99AfdwxRV73XPHGDc0E+qi+8wnMeAe6NhUD2xOkSXvLMA6kB+pao13OGTxlaTnhSKdLx
	 QzF6TGYBDmsEn7x6idq/HPfBtT3ES0O6Cu17fnJdm2kxqlgLukao81FX13Lmv/9i2JCvF
	 tZiaguNGF/kyyV6NGaxLRapP8K5PjVhh9bOJT5aGANMZin0aBxbmdSXk4AiYVUiHqig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338264;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=/fO+2v0K7drMXdmbG5QjPs9wA512S4S3C8IUXcxpcsQ=;
	b=o1AYZENomxIsf06HF8ir2kAW7JrjjL38e91CSXgEWdGlXQqoxMZNjv5biJELUE2EtgYK
	 Sa4uv6HWong1tv3oYNUuQ05Go/GLjhAb2LUnZ1a70hO4qPleav/8s64Msv6rken670utU
	 GxgFX4lpQsNw8qL6tsggnt+//Mo7/BaVbYH1P/Yp8a3phqnRe+VJ/KPt21B+lZ9OlWf9l
	 xsoHte4fRHy3utDX7rVLsYOn0bEaEBrDBLKIzedJoXg5OcmfCeG2ducdzKb1dpiaADPgj
	 sBTZGQ8hqvkHySjMqKob6Q/JgRXeEXwl0Doqo2Eli3lBibHs+jnQD+Pfp4EHw2bQPQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSzuTTiC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5138606A31F;
	Tue, 15 Dec 2026 12:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSzuTTiC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230051F00936;
	Tue, 15 Dec 2026 12:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338264;
	bh=/fO+2v0K7drMXdmbG5QjPs9wA512S4S3C8IUXcxpcsQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bSzuTTiCq0Q1Du5912Ea58oGYLfcyr3s7Xl4deHyi3efIQH/oFXXjSg2YrcwU0WDS
	 4Xb3Xw1pVBMsBp7AGjYSyHtCKOROWZts2O8c8vtoYxN/RihwNo0q8wqvpYbN3FrTgf
	 MNLPX+w2+9XxmuTuDfZOK9K3gCy7yqbhhbHrR4bpUS2WwanYpHX3qd5Cp+uzhbxlzO
	 X6S6KFyZcTwjX3s7WwXIZ3CQPiyMti2S69f+WxjmUpO4lpZbkV6NobPVRKGYZrRshP
	 8gHSM1Uwyhm6DWunnZzGZBBLBLjO2TN3RWgUqQbkIMOAIH05NNZ5KG1uRtl3ld279B
	 cCy36o2QoFPOg==
From: Vinod Koul <vkoul@kernel.org>
To: Dan Williams <djbw@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Frank Li <Frank.Li@kernel.org>, 
 Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
 Allen Hubbe <allenbh@gmail.com>, Ard Biesheuvel <ardb@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
 ntb@lists.linux.dev, Frank.Li@oss.nxp.com
Cc: imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
In-Reply-To: <20261015155118.3063149-1-Frank.Li@oss.nxp.com>
References: <20261015155118.3063149-1-Frank.Li@oss.nxp.com>
Subject: Re: [PATCH v4 1/2] dmaengine: change dmaengine_get_unmap_data()
 first arg to dma_chan
Message-Id: <179733825870.276377.10178335211665557567.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:07:38 +0530
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Thu, 15 Oct 2026 11:51:05 -0400, Frank.Li@oss.nxp.com wrote:
> Replace the struct device *dev argument with struct dma_chan *chan so
> callers do not need to reach into the dma_device internals to obtain
> the device pointer.  The implementation now derives the device via
> dmaengine_get_dma_device(chan), which correctly handles the per-channel
> IOMMU mapping case.
> 
> Prepare to make dma_device private and make dmaengine API consistent.
> 
> [...]

Applied, thanks!

[1/2] dmaengine: change dmaengine_get_unmap_data() first arg to dma_chan
      commit: 33be173da1099681778a95a04afe69ce68bac246
[2/2] dmaengine: replace dma_maxqp() with dmaengine_maxpq() taking struct dma_chan *
      commit: 58cb653c05ddd38fdfcda30e20936ebe6a4b4eb6

Best regards,
-- 
~Vinod


