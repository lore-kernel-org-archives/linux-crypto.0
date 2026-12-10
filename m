Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894329;
	b=iRTO9DXixVnSShQeaSBfYXGBj7dCePiXmnXLo3Ck5HF/FKtqKJ+sOJyaOuAEPCglVWNk
	 RLmHDm21szS1DdsxfVBBDjzKLIe60P5F8ZVMGUWUJMr8votu6hIbZlFaXQ54hjevyDMx6
	 GZWMpKbpNOBVFMAqi25hWpf8+kGwNm4oJcJn3bjybPEJeNzRpJh1XnjALoK9ZRiFxCDiI
	 9XKDt6LeTAtUcK2YvL+JBykXLIWevZdyM45iXeAoId+VwEODybqeelQs1pLdFMfbWKxio
	 ZcrADsFwO1dMN1q+aZBtwHJ7BlOMb9/h+1/SvT+ENGW2pe4nYhvFsHDQlJSpiPE840A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894329;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4Gac7S4s0HDrB8Zh4LkqRNhkqKBOjsWu+2VF0Pw4Kgg=;
	b=wwo4RNcRZq5oNVXr1qLVFU/7g6wOjoGg6z+slVF9bURPOnpHCPyUugVB8f1+xqxC/e17
	 ameRwy3qFJQJaUp+wovF0Gb2IhzU7i28Wy5V5OEobrdmU/UMnke1PhgTFNMN7JUWtmHYO
	 sLkC3bBurvQO6YGrVxkJ0ujTaD3P9CpFNpiqdANUA71XOk+anHlJH8Z16lL/6w1Eaoghy
	 lqGrnsCtMAZzBL4Whp68DYuck/F5YxjK0vQQz/8UlL4wopou76k06jrNjnhMArZIYW9aF
	 q5qnBhNswxTSv0Kt6ChUcdr1kARH1lO3aifAzq6N8nHi5ojlb8MI6waZcm+8v24eFoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnm9ZurR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 995B2606A680;
	Thu, 10 Dec 2026 09:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnm9ZurR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5BD771F00A10;
	Thu, 10 Dec 2026 09:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894329;
	bh=4Gac7S4s0HDrB8Zh4LkqRNhkqKBOjsWu+2VF0Pw4Kgg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gnm9ZurR4duLlGC7/0ou8cZgv//CH0xpt2HGJiJxcBpvlid9lk/RZfDv8JzdQIDB0
	 LOSPYi6p8JWDXMrQWrkwwqfqzSsNfx29xT1KZO+vqxoZ0xNHqgZBTLXX+8ftIJD1F3
	 AZgisFbPdnWsd+vLjdBm2qsMA1jB0ZdSB70HrYHhw/525FDM2KKSkeAePAPFCaTlL8
	 7lUVLnBh/j4Z93fCKXIlJdfTmW4/YARB+Hh93/DhZ3693nZh+NNCfw4d6uHdro/4CQ
	 H0mJfRZK3585AYrpDv0s/juUrD5nCn4fiGTcCP2xS+en2Dfh/w//1rk5jLHClhsw7r
	 15wWVC3B6vD8w==
Date: Thu, 10 Dec 2026 10:18:45 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Stanimir Varbanov <svarbanov@mm-sol.com>, Thara Gopinath <thara.gopinath@linaro.org>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org
Subject: Re: [PATCH v2 7/8] crypto: qce: Size CCM decrypt output DMA for the
 tag length
Message-ID: <pq75kuvbbft3ishkvm6xlclflb2rb5cuant66aukxogfvsymgx@rppartpn52v2>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-7-0031e63a95bc@oss.qualcomm.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-7-0031e63a95bc@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 02:39:35AM +0800, Wenjia Zhang wrote:
> CCM decryption replaces the input tag with an equal number of zero
> bytes. The driver instead requests a full BAM burst for the result
> buffer. When authsize is smaller than a burst, the output DMA waits
> for bytes that the engine does not produce and the selftest stalls.
> 
> Use authsize for the decrypt result tail and retain the burst-sized
> result buffer for encryption. Validate the mapped CCM output length
> against the payload, formatted associated data and result tail before
> submitting the descriptors.
> 
> Prepared with assistance from OpenAI Codex.

Drop these from your commit messages, it's irrelevant.

> 
> Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
> Link: https://lore.kernel.org/all/sashiko-outbox-242405@kernel.org/
> 
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
> ---
>  drivers/crypto/qce/aead.c | 39 +++++++++++++++++++++++++++++++++++++--
>  1 file changed, 37 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
> index a42e29750182ad43e8b487868856cbb82418de94..ff7a83234140c999fda502383f01e23bb2ed0bf0 100644
> --- a/drivers/crypto/qce/aead.c
> +++ b/drivers/crypto/qce/aead.c
> @@ -92,9 +92,15 @@ static struct scatterlist *
>  qce_aead_prepare_ccm_result_buf(struct sg_table *tbl, struct aead_request *req)
>  {
>  	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
> +	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
> +	unsigned int len = QCE_BAM_BURST_SIZE;
> +
> +	/* HPG 3.10/3.12: BAM decrypt replaces the tag with equal-sized zeroes. */

Please don't mention internal docs in upstream code. Most people don't
have access to it anyway.

Bart
