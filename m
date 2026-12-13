Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204995;
	b=pkiOF/k9t34+pwTJz1iP8Bb3Sd095WBlOABm1WL5PkoVQ/QlJv+kSqtfHMum7hgSnGgr
	 0Ke/TrdvtNXzIjGD7kN3F9au5ZzgNiLXnqieUXA6f+Nms3BwDRp5D+F26IkzmcTbf9Kdk
	 s1ZQ39/p5e0+T/+eIDbaIanTNmynQIflPDHbboM3ZH9UQ5dpzSqRNFJS3XhyoEwrSd0re
	 Z26LqhruwSCcI7z61Xk4sEpIyTarmrBDE/clEw5K/vZg9gOy3SnsnGyknTxvd5PUP/b1q
	 3CpyoXiZ8tryfllYGRHwGzAHrssT7qGw2A5Db0Y4fT2MDUR5bH77HEinEOcJk6c0abA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fYZ6G8mhtJSLuGIES+rIimqDuoRVEODvsMLgx66bRpk=;
	b=Jr81sbx9OZj3VxAqSuGosTIJ2gm67wWrpg2um9Ode/tyIpt292aF4dUe6k9SAbbBN8vi
	 PSAybocez+Cx3QJHPgfqn71KmDcpLL9z298ed/Z9Wyuhl6o8YZwuXs6rS8XtGxxAYvuWA
	 Oyv62XXMS6WIH0nMjFfy+RiecxqJBhRx3IgJU2EEwnLLm3nqI7HaBQ9sTl5pXNihDHEIY
	 Sw5PC0BLlwOhQsO48+IFzurtmFkabxGYRuEjoNGCrC/Bf+Vgv4xzt92TorGUeE2+9+R1g
	 TGx4srWO3DqN8OPRsaeEZ/BbsaCz/TZC5+sAvtlENLSzfDThHdsMyPDnQbVVlziBafQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRb1vYC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28DD606A31D;
	Sun, 13 Dec 2026 23:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRb1vYC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4DD1F01562;
	Sun, 13 Dec 2026 23:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204994;
	bh=fYZ6G8mhtJSLuGIES+rIimqDuoRVEODvsMLgx66bRpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IRb1vYC4OCOBXmTFO+th9L6JqE/t79t1b82TYH+EU6OE9HiEjD+Q0Er8imTMlwng2
	 X1BMyeYU5jIRinZ4QNBPkOeNi+y6R+UMoUVe00aYKyuiksa1AsGHyW3iF6sADRlPsl
	 iQU5p625+5banYWxjxdGTqCj7xZim8aQnF+MbdM3KLA3ky8bgzB67mogy07DRrM7Gj
	 UUKfAoQKtkgQ5QfTtAszGYL4M3AIkoWjpCRlxznyERLSrUtPhqj84knQYor8js476j
	 ibOTN9+T2/q621+9bb/3pl+uQjTSxuRuePyj4KRC3dQl6Bqa6CiKAQaw97jMHj9lJs
	 Z91MMVcP8oUvg==
Message-ID: <sashiko-outbox-267454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] crypto: mxs-dcp - Keep the state of a hash in the
 request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261213231310.397182-6-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-6-tomaspaukrt@email.cz>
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
Date: Sun, 13 Dec 2026 23:36:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] crypto: mxs-dcp - UAF on embedded ahash_alg structs in
  devm-allocated struct dcp
- [Medium] crypto: mxs-dcp: CRYPTO_AHASH_ALG_BLOCK_ONLY breaks virtual
  ahash requests
- [Medium] crypto: mxs-dcp: dcp_sha_enqueue() rejects >=3D 512 MiB hashes
  with -EOVERFLOW
- [Medium] crypto: mxs-dcp - teardown UAF in mxs_dcp_quiesce() without
  IRQ synchronization
- [Medium] crypto: mxs-dcp - race between timeout recovery and
  mxs_dcp_irq() corrupts data
--

commit 13acc4edc7f5b0812c9cfeb1edffe440bd0b66bf
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Keep the state of a hash in the request

This commit enables DCP hardware context switching, moves SHA state into the
per-request context with CRYPTO_AHASH_ALG_BLOCK_ONLY, and converts SHA
processing from a kernel thread to the slot-based workqueue path.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index e029864bf5e65..53b3c400558cf 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -130,9 +133,10 @@ struct dcp {
>  	atomic_t			irq_stat;
>  	struct work_struct		done_work;
> =20
> -	struct completion		completion[DCP_MAX_CHANS];
> -	struct task_struct		*thread[DCP_MAX_CHANS];
> -	struct crypto_queue		queue[DCP_MAX_CHANS];
> +	/* The core modifies the hash algorithms when registering them. */
> +	struct ahash_alg		sha1_alg;
> +	struct ahash_alg		sha256_alg;
> +
>  	struct clk			*dcp_clk;
>  };

[Severity: High]
Can embedding sha1_alg and sha256_alg in the devm-allocated struct dcp cause
a use-after-free on device unbind or probe rollback?

crypto_unregister_ahash() marks the algorithm CRYPTO_ALG_DEAD, triggers
WARN_ON(!alg->cra_destroy && refcount_read(&alg->cra_refcnt) !=3D 1), and
returns without waiting for remaining references to drop.  When
mxs_dcp_remove() returns (or mxs_dcp_probe() unwinds via err_unregister_sha1
if sha256 registration fails), devres immediately frees sdcp while a live
transform or a pending CONFIG_CRYPTO_SELFTESTS larval still holds a referen=
ce
to the embedded struct ahash_alg.

When that transform or larval later calls crypto_mod_put(), it accesses and
modifies the freed struct dcp memory.  Allocating the algorithms separately
with a cra_destroy callback (or keeping static storage) would avoid freeing
them while references remain.

[ ... ]

> @@ -741,294 +710,238 @@ static int mxs_dcp_paes_init_tfm(struct crypto_sk=
cipher *tfm)
> =20
>  /*
>   * Hashing (SHA1/SHA256)

[ ... ]

> +static int dcp_sha_enqueue(struct ahash_request *req, unsigned int nbyte=
s,
> +			   bool fini)
>  {
>  	struct dcp_sha_req_ctx *rctx =3D ahash_request_ctx(req);
> =20
> +	/* The hardware keeps the bit count of the message in 32 bits. */
> +	if (unlikely(rctx->count + nbytes > U32_MAX / 8))
> +		return -EOVERFLOW;

[Severity: Medium]
Should dcp_sha_enqueue() fall back to software instead of rejecting messages
of 512 MiB or more with -EOVERFLOW?

dcp_sha1_alg and dcp_sha256_alg register as generic sha1 and sha256 at
priority 400, and because this patch enables export_core, hmac_create_ahash=
()
now binds hmac(sha1) and hmac(sha256) to them at priority 500, preempting t=
he
software hmac-sha*-lib implementations (priority 300).  Standard SHA-1,
SHA-256, and HMAC streams of 512 MiB or more (512 MiB - 64 bytes for HMAC)
now fail with -EOVERFLOW, which is a functional regression for large HMAC
streams that previously succeeded in software.

Since SHA-1/SHA-256 block compression does not depend on total message leng=
th
and the state is already kept in the generic format, large messages could
complete final padding or fall back in software instead, similar to how
mxs_dcp_aes_enqueue() falls back for unsupported key sizes.

[ ... ]

> @@ -1107,53 +1020,49 @@ static struct skcipher_alg dcp_aes_algs[] =3D {
>  };
> =20
>  /* SHA1 */
> -static struct ahash_alg dcp_sha1_alg =3D {
> +static const struct ahash_alg dcp_sha1_alg =3D {
>  	.init	=3D dcp_sha_init,
>  	.update	=3D dcp_sha_update,
> -	.final	=3D dcp_sha_final,
>  	.finup	=3D dcp_sha_finup,
>  	.digest	=3D dcp_sha_digest,
>  	.import =3D dcp_sha_import,
>  	.export =3D dcp_sha_export,
>  	.halg	=3D {
>  		.digestsize	=3D SHA1_DIGEST_SIZE,
> -		.statesize	=3D sizeof(struct dcp_export_state),
> +		.statesize	=3D offsetof(struct sha1_ctx, buf),
>  		.base		=3D {
>  			.cra_name		=3D "sha1",
>  			.cra_driver_name	=3D "sha1-dcp",
>  			.cra_priority		=3D 400,
> -			.cra_flags		=3D CRYPTO_ALG_ASYNC,
> +			.cra_flags		=3D CRYPTO_ALG_ASYNC |
> +						  CRYPTO_AHASH_ALG_BLOCK_ONLY,

[Severity: Medium]
Does setting CRYPTO_AHASH_ALG_BLOCK_ONLY without CRYPTO_ALG_REQ_VIRT on
dcp_sha1_alg and dcp_sha256_alg break incremental virtual-address ahash
requests?

Because CRYPTO_ALG_REQ_VIRT is not set, ahash_prepare_alg() routes virtual
requests through the synchronous fallback via ahash_do_req_chain().  When a
caller issues a virtual crypto_ahash_update() or crypto_ahash_finup() with
buffered partial-block data (blen > 0), crypto/ahash.c clobbers the unioned
req->svirt pointer before calling the fallback:

crypto/ahash.c:crypto_ahash_update() {
	...
	if (blen) {
		memset(req->sg_head, 0, sizeof(req->sg_head[0]));
		sg_set_buf(req->sg_head, buf, blen);
		if (req->src !=3D req->sg_head + 1)
			sg_chain(req->sg_head, 2, req->src);
		req->src =3D req->sg_head;
		req->nbytes +=3D blen;
	}
	...
}

ahash_do_req_chain() then runs the fallback with req->svirt pointing at
req->sg_head and req->nbytes increased by blen, reading out of bounds past
struct ahash_request and corrupting the digest.  Similarly, when blen =3D=
=3D 0 on
a virtual crypto_ahash_update() with trailing bytes, ahash_update_finish()
reads the remainder written by the fallback's import, dereferences
uninitialized req->sg_head[1], and resets *blenp to 0, silently dropping the
trailing bytes.

hmac_create_ahash() wraps sha1-dcp and sha256-dcp at priority 500 with
CRYPTO_ALG_REQ_VIRT and forwards virtual requests directly through
hmac_update_ahash(), so any incremental virtual caller will hit this,
contrary to the commit message's claim that the fallback for virtual
addresses works.

[ ... ]

> @@ -1162,7 +1071,6 @@ static irqreturn_t mxs_dcp_irq(int irq, void *conte=
xt)
>  {
>  	struct dcp *sdcp =3D context;
>  	uint32_t stat;
> -	int i;
> =20
>  	stat =3D readl(sdcp->base + MXS_DCP_STAT);
>  	stat &=3D MXS_DCP_STAT_IRQ_MASK;
> @@ -1172,11 +1080,6 @@ static irqreturn_t mxs_dcp_irq(int irq, void *cont=
ext)
>  	/* Clear the interrupts. */
>  	writel(stat, sdcp->base + MXS_DCP_STAT_CLR);
> =20
> -	/* Complete the DMA requests that finished. */
> -	for (i =3D 0; i < DCP_MAX_CHANS; i++)
> -		if (stat & (1 << i))
> -			complete(&sdcp->completion[i]);
> -
>  	/* Let the BH work process the finished transfers. */
>  	atomic_or(stat, &sdcp->irq_stat);
>  	queue_work(system_bh_wq, &sdcp->done_work);

[Severity: Medium]
Can a late mxs_dcp_irq() race with timeout recovery in mxs_dcp_done_work()
and corrupt the next request's output?

mxs_dcp_done_work() holds spin_lock(&sdcp->lock) without masking IRQs,
clears sdcp->irq_stat via atomic_xchg(), and on timeout calls dcp_chan_fail=
()
and immediately starts the next queued request via dcp_chan_fill():

CPU0 (done_work)                  CPU1 (mxs_dcp_irq)
mxs_dcp_done_work()
  spin_lock(&sdcp->lock)
  stat =3D atomic_xchg(&irq_stat, 0)
  /* Request A timed out */
                                  mxs_dcp_irq() /* late IRQ for Req A */
                                    atomic_or(BIT(chan), &sdcp->irq_stat)
                                    queue_work(system_bh_wq, &done_work)
  dcp_chan_fail(..., -ETIMEDOUT)
  dcp_chan_fill() /* starts Req B */
  spin_unlock(&sdcp->lock)

mxs_dcp_done_work() /* re-queued */
  stat =3D atomic_xchg(&irq_stat, 0)
  dcp_chan_done()                 <-- completes Req B prematurely

The re-queued work consumes the stale completion bit from Request A while t=
he
hardware is still processing Request B, returning corrupted SHA digests or
AES ciphertexts and misaligning subsequent transfers.

The later patch commit "crypto: mxs-dcp - Reset the block after an error"
adds dcp_recover() to reset the hardware and clear irq_stat, but it still
does not disable or synchronize mxs_dcp_irq() before
atomic_set(&sdcp->irq_stat, 0), so the same stale-bit race persists under
PREEMPT_RT, threadirqs, or SMP.

[ ... ]

> @@ -1188,6 +1091,7 @@ static irqreturn_t mxs_dcp_irq(int irq, void *conte=
xt)
>  static void mxs_dcp_quiesce(struct dcp *sdcp)
>  {
>  	stmp_reset_block(sdcp->base);
> +	timer_shutdown_sync(&sdcp->chan[DCP_CHAN_HASH_SHA].timer);
>  	timer_shutdown_sync(&sdcp->chan[DCP_CHAN_CRYPTO].timer);
>  	cancel_work_sync(&sdcp->done_work);
>  }

[Severity: Medium]
Can an in-flight mxs_dcp_irq() re-queue sdcp->done_work after
mxs_dcp_quiesce() cancels it and trigger a use-after-free on sdcp?

dcp_vmi_irq and dcp_irq are registered with devm_request_irq(), so they are
not disabled or synchronized before mxs_dcp_quiesce() runs during
mxs_dcp_remove() or probe error unwind:

CPU0 (remove / probe unwind)      CPU1 (mxs_dcp_irq / done_work)
                                  mxs_dcp_irq()
                                    stat =3D readl(MXS_DCP_STAT) /* !=3D 0 =
*/
mxs_dcp_quiesce()
  stmp_reset_block(sdcp->base)
  timer_shutdown_sync(...)
  cancel_work_sync(&sdcp->done_work)
                                    atomic_or(stat, &sdcp->irq_stat)
                                    queue_work(system_bh_wq, &done_work)
devres_release_all()
  /* disables clk, frees IRQs and sdcp */
                                  mxs_dcp_done_work()
                                    spin_lock(&sdcp->lock) <-- use-after-fr=
ee

Disabling or freeing both IRQs before cancel_work_sync(&sdcp->done_work)
would prevent the work item from being re-queued after teardown.  Separatel=
y,
stmp_reset_block() runs before cancel_work_sync() without sdcp->lock, so an
active mxs_dcp_done_work() can access MMIO registers or restart DMA during
the reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231310.3971=
82-1-tomaspaukrt@email.cz?part=3D5
