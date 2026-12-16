Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461461;
	b=ifbYO2rQ9aVU532AzJOADRVpxF3UQfImI9y4ecetfUGz3814VmzQwFKh4yxfync1SD5S
	 T6pM0iJ+wDg9Rln4ixg/OKzCB7b1Zlm/WwbaeizRmbnldmuHXyw31iP9ITaUF18sF/XVp
	 D2JGkGYQmZKsGVz0UDWGqU9zeDWhP2ZpR2zUtlOl/HqPwwma+tivqhHBoKAYDnNjZ346y
	 usnzUIuIyhHQ1fJO0VD+gp8n/PEkxkkSYRsy0nuTQ2bZWR+OxWLHWKy4pVM3HRXGaJJ+o
	 ErrZknPns00P0+sfsoPNT5TKDWAYHsc6oopiSin1pyHBVeBK1mTG27kWZy7AB4312Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aPYV7lMvOgcNCvvcKpLczBeGKfpXUC9pKgDr19joHRw=;
	b=kKbFL1h10VG8NMpdMqYkmtGcyUpykv4pJ+AI6eLKVZYJPrpxxkRSxRJ4iCVfldh2d1Ru
	 nKeh/MgvP1WYu1jUbmr615g1ColhXigdCJDQZMQYOco3qY8hqt/L2jSpVZkE7p0SYQRLe
	 eT1KlI2pWFPLvHJNDJckgcIHRYI0tPb0q7M2b2Kh3/IewGsJJl7TNYwkZ5cIoW1Aruo93
	 JB0oW4YfukiPr5Ts+8wGnPaHeoLvbD3G7DsJa0an0M16+UTyhdembnRghfhDjJVS5RcXq
	 oGG8nWy66i0L6zuCFM8FFnpCVyp1R/I/UDLNLsYhjBO1jNzj6MMbU5sUmItjEc22UYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwlSlhJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 22FEF606A31D;
	Wed, 16 Dec 2026 22:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwlSlhJ5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 796C31F01562;
	Wed, 16 Dec 2026 22:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461461;
	bh=aPYV7lMvOgcNCvvcKpLczBeGKfpXUC9pKgDr19joHRw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MwlSlhJ5DsTHrCnzNXLmk40DsUJlq9P6M+SDODN5D6fNUooxF0Fj3GOsnwfi1BhKv
	 80ZEybxmHXYDud/v16vk/mHTCQBM6BzRMlcV8iU5EGdcSTCp1eyJEtA0KAVBgCEN1H
	 xbQL8IB9GgquVmOcyyA6i46SUftCL77saU2lsFCh4EzJxxIsaIjV9IH7XjSoPMlYTM
	 SPAzpUIYLJdLQh89t6ZLVwKjcELABwmtK/O9b3kjeJ5Jc/Ujo1P/q4PHzfCYA0pyBk
	 swFewJd6Geg6Ig9RplEdrvntMzTzJU22BYi/nC9VWkX0v/Eef8TQWK0xMASlWp2ZOJ
	 LT8SuGNgEU/9A==
Date: Thu, 17 Dec 2026 00:50:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 08/37] tpm: Reuse a per-chip command buffer
Message-ID: <ayMV0Q6d3YnyF-dm@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-9-jarkko@kernel.org>
 <sashiko-outbox-273962@kernel.org>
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
In-Reply-To: <sashiko-outbox-273962@kernel.org>

On Wed, Dec 16, 2026 at 09:35:56PM +0000, sashiko-bot@kernel.org wrote:
> CPU0                              CPU1
> st33zp24_pm_resume()
>   tpm_pm_resume(dev)
>     /* clears SUSPENDED flag */
>   tpm1_do_selftest(chip)          tpm_dev_async_work()
>     tpm1_continue_selftest()        tpm_try_get_ops(chip)
>       tpm_buf_init(...)             ...
>                                     tpm_put_ops(chip)
>                                       memzero_explicit(chip->buf, ...)
>       tpm_transmit_cmd(...)  <-- data race on chip->buf

Both of the issues can be trivially addressed.

diff --git a/drivers/char/tpm/st33zp24/st33zp24.c b/drivers/char/tpm/st33zp24/st33zp24.c
index 91d1278fe95a..40b0557d1748 100644
--- a/drivers/char/tpm/st33zp24/st33zp24.c
+++ b/drivers/char/tpm/st33zp24/st33zp24.c
@@ -574,8 +574,11 @@ int st33zp24_pm_resume(struct device *dev)
                                &tpm_dev->read_queue, false);
        } else {
                ret = tpm_pm_resume(dev);
-               if (!ret)
+               /* Serialize chip->buf with other users once resumed. */
+               if (!ret && !tpm_try_get_ops(chip)) {
                        tpm1_do_selftest(chip);
+                       tpm_put_ops(chip);
+               }
        }
        return ret;
 }

> [Severity: Medium]
> Does this loop swallow positive TPM2_RC_* errors from
> tpm2_init_bank_info()?

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 2a8a9946fb10..8d55c5c46ea9 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -531,7 +531,7 @@ ssize_t tpm2_get_pcr_allocation(struct tpm_chip *chip)

        for (i = 0; i < nr_alloc_banks; i++) {
                rc = tpm2_init_bank_info(chip, i);
-               if (rc < 0)
+               if (rc)
                        return rc;
        }

Br, Jarkko
