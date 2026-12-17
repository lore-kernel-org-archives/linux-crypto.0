Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507883;
	b=rTvn8teI7pXA9IRYWtYNV/hlTGOInE3zClVkyfTvuc7t5cRcpPs0iCXdByLNWIKQJSEo
	 jym4LCHQQu7Kp3H6z626HFj54vZenurb2kjnc15KSPFPZmQvWjC55XIg/bl9+97K6Of6P
	 1sFpmFxnJkcNiDxmk5nIea8qrTBepITqIhQO9VBkoRa6ndCZMp1WaskQgGE52RbjMdJPT
	 k/zuieq+vx3d9KEsuFjLO18WEY/GKdduZ0d6ZieAlYYXvbMO9R3eV2a/Z2MOMKDNNhLsg
	 dkEa0yc149XixJp9c+w3lx1bQcWt3JhtDwUc3B7rjo4VbkQZesnM59vsKgIXc4/zKHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507883;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=BPeRFAyUu6WgMhLhSB/8FgszhFua6arOxufby2j8fdM=;
	b=mq2fxOijdedW0rXl+wQHMPeREaCbhg+pgqI+1fSu3WnX+mACeewOIuwAkTEYPJIzUtM9
	 ZNvqymnrwvKxXaiNsqm91XxaVjnDRWR8c56nNk4Cbo6UmloqcfnBB/KXS18ANQM5pu+0n
	 WRZYxicIBqs1BXNy/pJi6tYk2dEUSJoX8WrxpqtBlqLFd9Ro/Vdzg99HnIAhegG41j8BZ
	 1wYBCQ/+VcUPafcjetB1Ivoc0hjJCYxHswrLvnYNAh49m2sJJ+EvnL8Zv+v8zHE1mjJwi
	 MVEqNNiDMQ0reXcntDLC4p8aUcNRkg9j0+wyJ6Jg3KBcAflGlChZS73VtgiGwf+X//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mMlb4VJl;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0990D606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0990D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mMlb4VJl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=BPeRFAyUu6WgMhLhSB/8FgszhFua6arOxufby2j8fdM=; 
	b=mMlb4VJlq/wt3LYOuVdVXQ52PuRnr0Hi8Xnu/oXuomDFOWRW8SlYBPDOAne+8Or9Mx9YtZVDTD5
	p1Tt7QxSDTLHGTcPs+z5FIdn/9efrwqTxFaVLhgXR0/UP/yrI6DyDA4IhPF8zv5YXRdp8qk2NcJ3+
	d0iisxgzwlRg7w8Mjp+HUwHn1RGjU+XTjk/h7qHHpkvbmPQRrHVVFwkMrLGS6MaT1rpqSi2GRRNl8
	PzOC2rv2m9z5i3bsbSlV54Epy6yoNCaXGy9Co31eSu5rosL9SC1l8XWb63HM85NkQ8c7KJ+I3Q60t
	CH4TL0FQ2L/kg1axbCCG6BIYZFMi0Qc9sRIw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe9uY-0000000AJRV-492e;
	Thu, 17 Dec 2026 19:44:40 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 19:44:38 +0800
Date: Thu, 17 Dec 2026 19:44:38 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Horia =?utf-8?Q?Geant=C4=83?= <horia.geanta@nxp.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: caam - Don't include <linux/mod_devicetable.h>
Message-ID: <ayPLJkFtRDYXBFAa@gondor.apana.org.au>
References: <20261207162816.944370-2-u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261207162816.944370-2-u.kleine-koenig@baylibre.com>

On Mon, Dec 07, 2026 at 05:28:16PM +0100, Uwe Kleine-K=F6nig wrote:
> The consumers of "compat.h" only need two different *_device_id:
>=20
> 	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|aux=
iliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device=
_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_m=
c_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3=
c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_devic=
e_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devi=
ce_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_e=
pf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_=
device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim=
_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_ser=
vice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|v=
chiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device=
)_id|zorro_device_id|cpu_feature)\>" $(git grep -l compat.h drivers/crypto/=
caam) | sort -u
> 	drivers/crypto/caam/caamalg_qi2.c:fsl_mc_device_id
> 	drivers/crypto/caam/ctrl.c:of_device_id
> 	drivers/crypto/caam/jr.c:of_device_id
>=20
> of_device_id is also provided by <linux/device.h> and
> drivers/crypto/caam/caamalg_qi2.c includes <linux/fsl/mc.h> which
> provides fsl_mc_device_id.
>=20
> So the include of <linux/mod_devicetable.h> can be dropped without
> replacement.
>=20
> The change passed a build test for arm64, loongarch, m68k, mips,
> parisc, riscv, s390, sparc and x86_64 using allmodconfig and brings us
> one step closer to the goal of removing <linux/mod_devicetable.h>.
>=20
> Signed-off-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> ---
>  drivers/crypto/caam/compat.h | 1 -
>  1 file changed, 1 deletion(-)

Patch applied.  Thanks.
--=20
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
