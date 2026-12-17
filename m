Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522519;
	b=dEVrOBwS9mH4P8dz/qtDy+cvHHDAwNA+lImpqbZQRzXnx0u2DWXwAl/5i7oP5kKC4GuE
	 twuqzc/2lTIwycOlYEWjRFN8Etl5jv0K7R7R3E/qlhDbCaFNb28nVVFe5XH949XtEKVuo
	 2yDeH4huEnEG332AySAA8hidyDduqSXRcoVIe0Z+VV85gi2g0A6RMhw2/Ml3io9CSEGRL
	 ta9h/zVf+oXCDN3gvAwN6bezaVwmxm7GgH3wBpTYK7Q5Od2caiqwQwohJ8ZT9ATz3oWuI
	 jk8w8g7Ok+pMuoxS0NJAbtAANZ1HKAcPl+nRsAXIqpZZzdnu10J+SVYoDGZi96VGwWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522519;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=GxWpJvxHVdwHaHNmmJ2j6ejqrwEIlR6HrNdgGdEvYc8=;
	b=Z8HYPsq3yYFeSjMB/byPhOno894kdC4OrGE2thhhbpp3JW21+sGkUM6C7k3wxqJES8z5
	 Ica8dizLHJgcdpUb8RvTNj1LwUS+6fP7VgUSTm9jvKqiPYt7qjM8RicAOk/IwQu7B2O2q
	 6fGa8PWhTFtPfqzpcJGY36iNV8CGCPQQxkzDpO5YjXgKvRyLO5R07J2r5/KDab4QSZoGi
	 fMW3yg3ZWmgRxRhwJPklOcmHGIiJaaP09LamDS58chmn83HGgbuqEKyBXJ6Y6sC3vWNHZ
	 jduKgtgrAtAnBRyzBEfhPWR1to0v+rowZdmqt+NWhXRG85fZ94I+TafFj8ewW3e1y3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuRRd+HJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF584606A31D;
	Thu, 17 Dec 2026 15:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuRRd+HJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F161F000D9;
	Thu, 17 Dec 2026 15:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522519;
	bh=GxWpJvxHVdwHaHNmmJ2j6ejqrwEIlR6HrNdgGdEvYc8=;
	h=Date:From:To:Cc:Subject;
	b=QuRRd+HJxvf7r1FLWrkEescD5gZJIWVH5IDtjfQhfFi6Od4gOBsU3JQHm77hTOtE0
	 eMyAXvHNcqJKumaKqlTZ/FTvKDE+FSVJoP9AR5J4QoC0PRwb8aiwzn4nhhdZXx7iee
	 JyLKmGnB7I+AP73QEKTkqSzaup5uzHE7sJYLDkJcGVyImoiwT5oRshe3NHu4E1EPJ8
	 MoZduE4sKmZggYAsqOroegaua7LGZwyOc/XZJ1hKiMTwhmoJ2i3vxoCT5iwYOt5YOg
	 9OievZsu51byWkHFOVhOhHycz8fWuhP7C9EPh3JaTFxE3mcA3iOt9IK8mrj9ImdPn8
	 uZPfIeuGOACbw==
Date: Thu, 17 Dec 2026 15:48:35 +0000
From: Mark Brown <broonie@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Linux Crypto List <linux-crypto@vger.kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	soc@lists.linux.dev
Subject: linux-next: manual merge of the crypto tree with the arm-soc tree
Message-ID: <ayQEU9l-fJGGH34b@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="KsnpUCFvuYZNodKI"
Content-Disposition: inline


--KsnpUCFvuYZNodKI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the crypto tree got a conflict in:

  arch/arm/configs/multi_v7_defconfig

between commit:

  fc5dca8a25414 ("ARM: defconfig: qcom: Drop Qualcomm SoC drivers with defa=
ults")

=66rom the arm-soc tree and commit:

  1cfae84514ceb ("crypto: qce - split the crypto driver into core and crypt=
o parts")

=66rom the crypto tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/arm/configs/multi_v7_defconfig
index c64916fdbb985,673d6f602d050..0000000000000
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@@ -121,7 -121,6 +121,7 @@@ CONFIG_ARM_RASPBERRYPI_CPUFREQ=3D
  CONFIG_ARM_SCMI_CPUFREQ=3Dy
  CONFIG_QORIQ_CPUFREQ=3Dy
  CONFIG_CPU_IDLE=3Dy
 +CONFIG_CPU_IDLE_GOV_TEO=3Dy
  CONFIG_ARM_CPUIDLE=3Dy
  CONFIG_ARM_PSCI_CPUIDLE=3Dy
  CONFIG_ARM_ZYNQ_CPUIDLE=3Dy
@@@ -582,7 -581,6 +582,7 @@@ CONFIG_TEGRA_WATCHDOG=3D
  CONFIG_QCOM_WDT=3Dm
  CONFIG_MESON_WATCHDOG=3Dy
  CONFIG_DIGICOLOR_WATCHDOG=3Dy
 +CONFIG_ARM_SMC_WATCHDOG=3Dm
  CONFIG_RENESAS_WDT=3Dm
  CONFIG_RENESAS_RZAWDT=3Dm
  CONFIG_RENESAS_RZN1WDT=3Dm
@@@ -1135,6 -1133,18 +1135,6 @@@ CONFIG_ASPEED_LPC_CTRL=3D
  CONFIG_ASPEED_LPC_SNOOP=3Dm
  CONFIG_ASPEED_P2A_CTRL=3Dm
  CONFIG_QCOM_COMMAND_DB=3Dm
 -CONFIG_QCOM_CRYPTO_CORE=3Dm
 -CONFIG_QCOM_GSBI=3Dy
 -CONFIG_QCOM_OCMEM=3Dm
 -CONFIG_QCOM_RMTFS_MEM=3Dm
 -CONFIG_QCOM_RPMH=3Dm
 -CONFIG_QCOM_SMEM=3Dy
 -CONFIG_QCOM_SMD_RPM=3Dy
 -CONFIG_QCOM_SMP2P=3Dy
 -CONFIG_QCOM_SMSM=3Dy
 -CONFIG_QCOM_SOCINFO=3Dm
 -CONFIG_QCOM_STATS=3Dm
 -CONFIG_QCOM_WCNSS_CTRL=3Dm
  CONFIG_ROCKCHIP_IODOMAIN=3Dy
  CONFIG_SOC_TI=3Dy
  CONFIG_KEYSTONE_NAVIGATOR_QMSS=3Dy

--KsnpUCFvuYZNodKI
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEyBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmskBFIACgkQJNaLcl1U
h9DOFAf1GK5K7Dktz3rhD+AjGNja1l+C1YFYAvN8212QVgYVHMJrXUlm7hGyv7Cu
EUjYnhzAQwACILdNBdFPAEl9GpYup0qyJlXPAlOTCsBV/dzx4GzKEut7ez+EUY9w
LglkR8zJEM8pixiajz0hhKGZoOtyK3RlzakkghVVTYyccUsdZpN+lXx7wBVwpfJ7
qaoqMqdXCZ9ySgCA7J8T/gPwxGIF7NSmTehGMEKwv/nMYNBJTbn7cNRdX43uJJIs
LXBZJeKnTbVLpkFjSz7OOTl0r6zuXFwHw01RZhyOFLhisCnbV1KBT6VtCYvFSeBC
J5MLWhAYdGJU1gPjThSMOR06OtPu
=9w2l
-----END PGP SIGNATURE-----

--KsnpUCFvuYZNodKI--
