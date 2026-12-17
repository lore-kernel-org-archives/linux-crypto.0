Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467303;
	b=uXFkBJu9i3ofc+YaaUbnVPFDHUMq2h3sWUPTVK0/lDXWVF6WfZFELQy7juFdRZ5KuT2W
	 UDUwsRSL1Jw7jKyHBCFc2n/y3NrinCj5b+NcztzlZqQvNTF28JDPOSckzywvQiasli7P7
	 tkt4hs8Vd4VA6P6fPeELsdsp515/BsAy1YGOB+dqlaYHKggfoqtLhkiX+wycFqcZVixM4
	 RWGhVjZHayCSS94NrLI6K8RzuhAVbiYBilibxMaVvGJ8lzEgLBNIMHa/tpOd8mijxhz/R
	 QXi4wvklzGK7XP8TkqZeYfIfYtG1b6/w39i1meow1UhAsT/GkzJAum0LOf56ID5laQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1is38AD2DBAQ44JrpY21oIoNZdwLDBJP5NhUgAtUNro=;
	b=abeQRCtPPYqbPIqOrlIsO3CUKJbDif4gIo1n/ZcIm+75b5DjK5QwXxm5oyDcJmJhOzCv
	 JF5zlZywoSJqkTup0Z7J/edq+NmtgL5WhR77XbOl0C93Dj8rI/pEzlbg1LngCl3WD5EmM
	 9zfDJUUu2PN3rL69uWJyAflnkyZOWIaozqUnTk+Gxdv/wb5+02xLJI1hvdeeJOmvXqWzi
	 RnnPzmWDaONUxPzCiv06EIxT30q2pfYoKI5BXTjAc+AyTxZ5tIoFnTa3TTp/o81AalbLt
	 bOoa9xUi38X2PsUHV58j2fhzSz4wIAQEYjenkwcGbCupnTFP/uDdME59IFBlDpebWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaL9hLjc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C99606A31D;
	Thu, 17 Dec 2026 00:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaL9hLjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6061F00936;
	Thu, 17 Dec 2026 00:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467302;
	bh=1is38AD2DBAQ44JrpY21oIoNZdwLDBJP5NhUgAtUNro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eaL9hLjc4sK07GC9+nVsIBc9BNRzMN0BzOaur4FMJe4OQr0KWzLUt7Wr7kF42ogkZ
	 +MEQ6jail8qcGKn/K1s1INoq2gQycJkfEz9L9H2t/JefnwocoaK25m4Vxxsd/Af2Si
	 IVD5nYOYLr8ShqolIDYAT6934A1TfMjeUMdbXyioyweMBx65pAV1+CdAy+YIfe0fau
	 bGCLiA9pT82fmSphnIcy99nU2jxxY9b1rrZk8chg7tioam1szprg/dbHRcK9rrkOOw
	 1SG1Uo6v/VlQdKonrV/DMLoDQLTGHELKtdjUF/dGDacJq6LalyVMj/OcSnUGNya6Fu
	 Zvg3l1EV+4MOA==
Message-ID: <sashiko-outbox-274255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/37] tpm: Reuse a per-chip command buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: "Jarkko Sakkinen" <jarkko.sakkinen@opinsys.fi>, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Hannes
 Reinecke" <hare@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "sigma
 star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261217000802.3450604-9-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-9-jarkko@kernel.org>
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
Date: Thu, 17 Dec 2026 00:28:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tpm: tpm_tis_resume() and tpm_pm_resume() race on chip->buf
  without tpm_mutex
--

commit fbd4842a4ba45b9fa9d61431578aceb38b9e2c6e
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm: Reuse a per-chip command buffer

This commit embeds a single command buffer in struct tpm_chip protected by
chip->tpm_mutex, replacing per-command allocations across the TPM core and
trusted keys code.  It also wipes chip->buf in tpm_put_ops() and wraps the
ST33ZP24 resume self-test in tpm_try_get_ops() / tpm_put_ops().

> diff --git a/drivers/char/tpm/st33zp24/st33zp24.c b/drivers/char/tpm/st33=
zp24/st33zp24.c
> index 91d1278fe95af..40b0557d17480 100644
> --- a/drivers/char/tpm/st33zp24/st33zp24.c
> +++ b/drivers/char/tpm/st33zp24/st33zp24.c
> @@ -574,8 +574,11 @@ int st33zp24_pm_resume(struct device *dev)
>  				&tpm_dev->read_queue, false);
>  	} else {
>  		ret =3D tpm_pm_resume(dev);
> -		if (!ret)
> +		/* Serialize chip->buf with other users once resumed. */
> +		if (!ret && !tpm_try_get_ops(chip)) {
>  			tpm1_do_selftest(chip);
> +			tpm_put_ops(chip);
> +		}
>  	}
>  	return ret;
>  }

[Severity: Medium]
Does tpm_tis_resume() still call tpm1_do_selftest() on the shared chip->buf
without holding chip->tpm_mutex?

drivers/char/tpm/tpm_tis_core.c:tpm_tis_resume() {
	...
	if (!(chip->flags & TPM_CHIP_FLAG_TPM2))
		tpm1_do_selftest(chip);

	tpm_chip_stop(chip);

	ret =3D tpm_pm_resume(dev);
	...
}

Because tpm_dev_wq is not WQ_FREEZABLE, tpm_dev_async_work() can run during
suspend and resume.  If tpm_try_get_ops() in tpm_pm_suspend() fails in
tpm_chip_start(), it unlocks chip->tpm_mutex before tpm_pm_suspend() sets
TPM_CHIP_FLAG_SUSPENDED and returns 0:

CPU0 (suspend/resume)                 CPU1 (tpm_dev_wq)
tpm_pm_suspend()
  tpm_try_get_ops()
    tpm_chip_start() fails, unlocks
    chip->tpm_mutex
                                      tpm_dev_async_work()
                                        tpm_try_get_ops()
                                          locks chip->tpm_mutex
  chip->flags |=3D TPM_CHIP_FLAG_SUSPENDED
  return 0
... suspend aborts or wakes ...
tpm_tis_resume()
  tpm1_do_selftest(chip)
    tpm_buf_init(chip->buf, ...)
                                        tpm_put_ops()
                                          memzero_explicit(chip->buf, ...)
                                            <-- wipes chip->buf mid-command

This corrupts the in-flight self-test command or response in chip->buf,
causing the resume self-test or concurrent TPM command to fail.

On weakly-ordered architectures, tpm_pm_resume() also clears
TPM_CHIP_FLAG_SUSPENDED without holding chip->tpm_mutex or a release barrie=
r,
so a concurrent tpm_try_get_ops() caller can observe the flag cleared before
the preceding chip->buf writes and chip->locality =3D -1 in tpm_chip_stop()
become visible.  Acquiring chip->tpm_mutex across tpm_tis_resume() and
tpm_pm_resume() would serialize both chip->buf and chip->flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217000802.3450=
604-1-jarkko@kernel.org?part=3D8
