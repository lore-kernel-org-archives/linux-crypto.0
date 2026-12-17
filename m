Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518693;
	b=cndtNtBf7aFSvV1spZM6Htt3FVxk3FIHXOdXfv0ebRScmVb+2rqSpm+W8VpYzdcRvCBs
	 ieX4V4efGZfm9YqJ9UbNjh7XTsLWboJHOR+yPCYas9Q9oxHqe0ytex1mHWJgENAdNJuW2
	 SgfD78NOBeIO+NsqQU//qOZn3afdmmifZSKSSTRKEtr9LdEaJsIKkwUABtGL2K9Z6d4C3
	 Hh90YHpX+dldZoJPgox1xdpvLLlk7sfk0BhQHfNA21DUESqh6fIvJsM/nFDX2piIJ+YQ2
	 6Zvc7K+qRVlYyWmx+QkgFIUYG5n0IHTxeMzeKqUQF8fSpPiv5cCo7++fDJZyqMS1V0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518693;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=v2RKmj668DH6rFQkW1NWxs+1W1BkRiF8gtPFOPBUVU8=;
	b=uFX+mr3OP3bTOpriTznlrpscE+hwkEjfQzY4tWCUeT687YtdoJ2ixSog1aZJct5Jlwjl
	 JnVqhf/zJ6gmoFpEv6QLwi6tZ9HvPPbNrot2bW9+ZC1zvoAGgeHN9I90FxZKcEixZ2vvt
	 wlU/4wKfoOgPlDeXbbPEBkWuFI1UCAFN17uYKtzPF7x2aZ+eiquwwEfppXRgEIxsGxDu5
	 1ncH/Kyz4m24jWxh3rPElxjIcKO/S1lVQFquEcxsZumvakK8v/h+6DPIWea7UdtWdgWHU
	 2TCzLl6M7iOPunka99C3mvu1ZoctX8pG76oZYW/4lesqBIDfRR+ylTTe7TpbCqHAe7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge2MsgF8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2784606A323;
	Thu, 17 Dec 2026 14:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge2MsgF8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90FF1F00936;
	Thu, 17 Dec 2026 14:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518693;
	bh=v2RKmj668DH6rFQkW1NWxs+1W1BkRiF8gtPFOPBUVU8=;
	h=Date:From:To:Cc:Subject;
	b=ge2MsgF81ULasVsUCGPboLmEUAbVBAULIZzrWux1o3Xi4sBYA3sqr0/Qd0+NA+E8T
	 pnhSpT/B2ioCR4amPoLppZTYGUel1bcJx+DBPZ1uuVX0TxrFgX6c12S7vAxEnRrFAo
	 X/zuKs8FSs8RaNuXhCYPb7Xz8W0Y53tjx2d43WRcIs/5vCh4ktZfJnXezGyuEotAZk
	 0rROc2kfKK6oCev6kY1CFHemf2d+DlZzID3avVkWuBBXg3wmJAZZyeKcKCaeRFgO+7
	 jG0qUQGGXyk7JXb1Tb+z9kd+pa+pURDrD6kLX23RdjuzEhwokNQv0Hp7DE2fMKrEyI
	 6WPgoG953LxbA==
Date: Thu, 17 Dec 2026 14:44:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Linux Crypto List <linux-crypto@vger.kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the crypto tree with the origin tree
Message-ID: <ayP1YW6A65qnhFjm@sirena.org.uk>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="e/aa1sKv0FdYNx5m"
Content-Disposition: inline


--e/aa1sKv0FdYNx5m
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the crypto tree got a conflict in:

  drivers/crypto/qce/core.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  1cfae84514ceb ("crypto: qce - split the crypto driver into core and crypt=
o parts")

=66rom the crypto tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/crypto/qce/core.c
index a009c791417b7,82ddb940f774f..0000000000000
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@@ -190,13 -203,34 +203,34 @@@ static int qce_check_version(struct qce
  	return 0;
  }
 =20
- static int qce_crypto_probe(struct platform_device *pdev)
+ static void qce_put_parent_module(void *data)
  {
- 	struct device *dev =3D &pdev->dev;
+ 	module_put(data);
+ }
+=20
+ static int qce_crypto_probe(struct auxiliary_device *auxdev,
+ 			    const struct auxiliary_device_id *id)
+ {
+ 	struct device *dev =3D &auxdev->dev;
+ 	struct module *parent;
  	struct qce_device *qce;
+ 	struct resource res;
  	int ret;
 =20
+ 	/*
+ 	 * Registered algorithms only pin this module. Pin the parent driver's
+ 	 * module too, so that it can't be unloaded - taking this device and
+ 	 * the algorithms with it - while transforms are still in use.
+ 	 */
+ 	parent =3D dev->parent->driver->owner;
+ 	if (!try_module_get(parent))
+ 		return -ENODEV;
+=20
+ 	ret =3D devm_add_action_or_reset(dev, qce_put_parent_module, parent);
+ 	if (ret)
+ 		return ret;
+=20
 -	qce =3D devm_kzalloc(dev, sizeof(*qce), GFP_KERNEL);
 +	qce =3D devm_kzalloc_obj(dev, *qce);
  	if (!qce)
  		return -ENOMEM;
 =20

--e/aa1sKv0FdYNx5m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj9WAACgkQJNaLcl1U
h9Aj9Qf/frd6lIZjZBo27axD58Er+ZL2Gbat+a3nDh4KXe4bfcJ18GSMpkQrtGJB
jPQ5R/8TkyU1i4f5FBRIlLhVZMREUV+2OoT1RPJ6hEL19bhbJCpys+0FxPQF/e9w
TFGTHsFvyqtQuYIuxNY1eounX7P7LPOdFiaeElTIi2rm+JGFA8u3GphmdXAVl6IM
d8l4VWJxv9JN7oJwYg2sP3t4xdX0Sxwy7M6s7DEeKVv/H7aBzZ8K7UhhU8sVoHoD
hyVPqUCukw+dqbV/vdQ7UK67Re1F1Sl5AQUjIDH9DNAqQQBfZ/sN/4AyEnZjAjC6
iKGPouyvyU8kFvmd7yNS0jX3TO0qUw==
=XoVM
-----END PGP SIGNATURE-----

--e/aa1sKv0FdYNx5m--
