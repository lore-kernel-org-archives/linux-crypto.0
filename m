Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338278;
	b=TusuS0jcJbuBCaSeYFBjNhSXOqU7UEHRtxf/B4uzruQ3/MR1PSSkcq/4K6PtVXTEblh9
	 6eeHuvm20gYZ3F7qK2dop4VK8eVKSl1y5STvCGeW//zGdx5oEodDftYfv/fwEqORRn7PC
	 ltp90adTvzHgjabGY33x2RHV9aF4oFxmp0800uvxtQ5dmz1ZlT1lDUM+X9jFo7rL17jst
	 VswjdEKC5hdBJyuS9hOi28fr2rbE/fhADiDRjKaBkCqwPMLTxlfypEdn/spWL4jkXI1VX
	 Id3ygYYuyLL1K88Xw7MKMnZHxL20D0jOyI5AqspJehjClSCPoeGCzLKZ2AjgF4A83xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338278;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=XuHe6xQ6LrKvaoHz3hJnjUv7DI9mqnnz7+H0I2zTDfQ=;
	b=2gfYuUsjr7XFIOgYX0rWHl+z/WljWYvoDi0TS+xzhv3+udjJQHr+KdpSRJLde91UdzIc
	 Sew5BvMSKUb+BAWhfxwBgUHC9k1DDd59qdGZRZmHwe3ZhpzR8wKEk/Oq+2tlWRaApVyYk
	 zkobYioi/nwVR5OVwRAxx7b4uXV8BNv1s4GEozMNzZH+GPIDyNfgIcw3vTNSntwEuPvxv
	 NYfIuyM36WvAvZ/+q5aD3ffPnmNBGigIO/Ny56oHfcHBte5NnVrxDnGjGFU2SMIO02tlS
	 MyL0//NF6MTpvVgji54hZC/1gbdpep1J7F+aMPiqyu2TadWqs0yuS/4sfvkFdoCqE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNJuLhrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC31606A31D;
	Tue, 15 Dec 2026 12:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNJuLhrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCA21F00936;
	Tue, 15 Dec 2026 12:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338278;
	bh=XuHe6xQ6LrKvaoHz3hJnjUv7DI9mqnnz7+H0I2zTDfQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dNJuLhrpLxGGK7MQGXZjS0GE5ftK2U0Zy0lXFQBwJy5wLlSFfq4+ZfThGDPulIf49
	 7inw9DaLYWxHSLOqD7qlVq6ktPvGGfakC6eUeMExGBomihYDWVPRBaIH4Im49z8I15
	 LZAhLTMKIoDibhi4X76uxbK1FABjQHGFZKaDfrSD6sJd3RsLYvTDoHB0aVMudDuZBw
	 OmsEtj5Tok6jCsMjzljD2QoCQ6fb59peYqIU8txKOAFXmty7rNWM9UtUaJhDixQsl1
	 A0h37rqjtZhePPHMrsdWvYa7UtwBQF8t/uoYxAbp7ItvtjnYrmx6WkoAfxX9pxwiSa
	 WaMuiNqymL1iQ==
From: Vinod Koul <vkoul@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Frank.Li@oss.nxp.com
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>, 
 Peng Fan <peng.fan@nxp.com>, Dave Jiang <dave.jiang@intel.com>
In-Reply-To: <20261103-async_tx_dma-v2-0-3afc7c59362c@nxp.com>
References: <20261103-async_tx_dma-v2-0-3afc7c59362c@nxp.com>
Subject: Re: [PATCH v2 0/7] async_tx: use DMA Engine APIs
Message-Id: <179733827481.276377.14500785328482680993.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:07:54 +0530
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


On Tue, 03 Nov 2026 14:52:31 -0500, Frank.Li@oss.nxp.com wrote:
> Use DMA Engine APIs to prepare make dma_device private.
> Last patch mark async_tx as deprecated.
> 
> Depend on below two patches
> https://lore.kernel.org/imx/20261014190337.1718622-1-Frank.Li@oss.nxp.com/T/#u
> 
> base on https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git/
> branch: next
> 
> [...]

Applied, thanks!

[1/7] async_tx: use dmaengine_desc_set_callback()
      commit: 65fc1bc54f642e02f517623bb3ebec15681f607f
[2/7] async_tx: replace direct ->device_prep*() calls with standard DMA engine API
      commit: 99156f76bbf4e16c0ef816789478bbe7595ba70f
[3/7] async_tx: use dmaengine_get_dma_device() instead of chan->device->dev
      commit: 969dab1e9435772dd900fd51c130e3d75c4a7a71
[4/7] async_tx: use dmaengine_prep_dma_(pq|pq_val|interrupt|xor) instead of direct callback
      commit: 8e6d0564250ffa185d24b064a778e5fa5e698a60
[5/7] async_tx: convert to dmaengine_is_*_aligned() helpers
      commit: bf763c4392b3088259d930bd70a1d9982024c380
[6/7] async_tx: replace open-coded cap_mask accesses with dmaengine_has_cap()
      commit: 647b09e6b3b6a42fbcb66e8f74d43456e59e2d70
[7/7] async_tx: Mark as Deprecated in Kconfig
      commit: 922fcae07a737885b36672a06d1371b20613d125

Best regards,
-- 
~Vinod


