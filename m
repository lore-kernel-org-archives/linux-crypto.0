Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042644;
	b=JVr6e6mK8gxWph8J4TZ1a+WjBaIpSyk6fBU2o/0vwBR+224hY1Bka7n00mItlWMGXALN
	 Rtit7w/47JnadklRfYRI4IqKbAJWrN/v48neRWyWEYkpRPWBRGO+sr72JSWfB35N8M9q7
	 Hs+rvD0hao0Dww4fptjNw3m4ArDjeXbje8qO0AXJ8m09IhyBJtMdVUuy5CzFl91nVr75v
	 eQ8ePMpdJhy+F4Gf2zZO+aEbWW94oHWejxjLdnBQrXzf65fS1U4MMws2k0w6lxnOugOrQ
	 0aT1h7p8PiJzgaAF7d7SC/448Ic5zM17VUKy43RhpruIesZt9bJ6jVMPvUCUrZfTlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042644;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IvNG0IVdh6a3p63fNsNNH7rvPStbJ9CnmHoEOkvfQG0=;
	b=IEiawY3LcaP9aO1IkSAeXMzC4hnOYCMtWppFrtomg5Ag6y5/AxaJgYYU4l5VbgU9pBp6
	 4vZgCTOd9C5ng1iJVwlghcWFe1Y6U/sMrdbnVbQ5+v2S063wjO85QjDglBQcz7hj0+ns4
	 IPJ6FzRqVgcACSS8xaP7lv6l+DdvV91sWjl9pSc0udNTpA62TVSThHdkLwFQJjSlfxbhB
	 olI/5+LvBC6i9MztklQBsgNQbvu8rzYtup4QwWSo7gzfDpP4G2b+rVvAwPz4L4tolGzTT
	 KVM2fqHnflTUahqgUUzARryjHEoqUzOS9qFp+9QxAkRSRquN4aSfkUe+rsNc2+QIUQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rjYqgAii;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A27606A32F
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 12:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rjYqgAii
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796042639; x=1796301839;
	bh=IvNG0IVdh6a3p63fNsNNH7rvPStbJ9CnmHoEOkvfQG0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rjYqgAiiur3iy7jxP5qZZkeGpeiRUCQ9YqNfZrnZRchHw+Kv1xjzPtNHLqZrFfFHI
	 BXjc6326vvMAz1OjLbrmvvykJn3jjiLXG6FE9vm6mKq/K5zGnH71hCyCOPNGSrgVq6
	 UEbZR2uDGD2pbT/8ewixXdrVY36ARBNHsYMZVGwvkAfFSoZboW29h7WreW8UCkxAzg
	 f3fAJ/vbJjao9ZJNNPnoNRdlt/me/VVGaqvNaVIs14UMkurw4OKVeE0LUhc0BfDjEi
	 BEeRaDw5pSYDj1wZzHxUJzhan14hYwwBjoXHBOnWakuqhuhh3WquGWEmnZhI2FqRvJ
	 evtQrc3x0eapg==
Date: Mon, 30 Nov 2026 12:43:51 +0000
To: Thorsten Blum <blum@kernel.org>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH v5] crypto: atmel-ecc - fix missing ECDH public key validation
Message-ID: <20261130124327.200984-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 2cfc62e4326fb716bc122e61aabc4fbc56ec9d33
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

atmel_ecdh_compute_shared_secret() passes the peer's ECDH public point
to the ATECC508A/608A/608B secure element without software validation;
only req->src_len is checked.

Validate the point in software before it reaches the I2C command, the
same check crypto_ecdh_shared_secret() performs for the generic
"ecdh-nist-p256" implementation: call ecc_is_pubkey_valid_partial()
and reject the request if it fails.

Fixes: 11105693fa05 ("crypto: atmel-ecc - introduce Microchip / Atmel ECC d=
river")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v5: Regenerated the diff and verified. Renamed
atmel_ecdh_peer_pubkey_valid() to atmel_ecdh_validate_peer_pubkey(), since
it isn't a predicate. Grouped the crypto/internal/* includes together
before the other crypto/* includes, each group alphabetized. Removed
personal validation claim that could be confused with the vulnerability
having been verified on hardware. (Thorsten Blum)

v4: Clarified that the missing check is software validation, since the
device may still validate internally in hardware. Reordered the
crypto/ includes alphabetically. Dropped the curve-NULL check
(ecc_get_curve(ECC_CURVE_NIST_P256) never returns NULL) and the length
check (the caller already validates req->src_len). Validate directly
from the already-populated ECDH command buffer (work_data->cmd.data)
instead of a second sg_copy_to_buffer() from the scatterlist, avoiding
the extra copy. (Thorsten Blum)

v3: Shortened the commit message, moving supporting detail below
this line. No functional change.

Both implementations register as crypto_kpp "ecdh-nist-p256"; this
driver's higher cra_priority (300 vs. the generic implementation's
100) is why it's selected instead whenever an Atmel/Microchip ECC
device is bound, so the generic validation never runs for this
driver.

v2: Fixed the crypto/ecdh.c function names (ecdh_compute_value() is
the registered callback; validation happens in
crypto_ecdh_shared_secret()) and dropped the unsupported Bluetooth
SMP reachability claim. (Thorsten Blum)

This has not been tested on hardware. The ATECC608A-TFLXTLS datasheet
(Microchip DS40002138A) describes the ECDH command (opcode 0x43)
combining the stored private key with the input coordinates directly,
with no on-curve or range check documented. Its "Public Key
Validation Support" feature is the Verify command's
Validate/ValidateExternal modes (AN8932), which validate a
persistently stored key against a certificate chain at provisioning
time, which is a different operation from validating the ephemeral
peer public key given as live input here.

Verified by applying this patch to an unmodified kernel tree and
building drivers/crypto/atmel-ecc.o directly (make drivers/crypto/
atmel-ecc.o), confirming it compiles cleanly with no new warnings or
errors. The point validation reuses ecc_is_pubkey_valid_partial()
unmodified, reading X and Y directly out of work_data->cmd.data, which
atmel_i2c_init_ecdh_cmd() already documents and populates as
big-endian X (32 bytes) || big-endian Y (32 bytes) -- the same layout
crypto_ecdh_shared_secret() expects from req->src before this driver
ever sees it.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 drivers/crypto/atmel-ecc.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/crypto/atmel-ecc.c b/drivers/crypto/atmel-ecc.c
index b538e818a26f..c0883ef5bf5a 100644
--- a/drivers/crypto/atmel-ecc.c
+++ b/drivers/crypto/atmel-ecc.c
@@ -18,7 +18,9 @@
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
+#include <crypto/internal/ecc.h>
 #include <crypto/internal/kpp.h>
+#include <crypto/ecc_curve.h>
 #include <crypto/ecdh.h>
 #include <crypto/kpp.h>
 #include "atmel-i2c.h"
@@ -146,6 +148,20 @@ static int atmel_ecdh_generate_public_key(struct kpp_r=
equest *req)
 =09return 0;
 }
=20
+static int atmel_ecdh_validate_peer_pubkey(const u8 *pubkey_buf)
+{
+=09const struct ecc_curve *curve =3D ecc_get_curve(ECC_CURVE_NIST_P256);
+=09u64 x[ECC_CURVE_NIST_P256_DIGITS], y[ECC_CURVE_NIST_P256_DIGITS];
+=09struct ecc_point pk;
+
+=09ecc_swap_digits(pubkey_buf, x, ECC_CURVE_NIST_P256_DIGITS);
+=09ecc_swap_digits(pubkey_buf + ATMEL_ECC_NIST_P256_N_SIZE, y,
+=09=09=09ECC_CURVE_NIST_P256_DIGITS);
+=09pk =3D ECC_POINT_INIT(x, y, ECC_CURVE_NIST_P256_DIGITS);
+
+=09return ecc_is_pubkey_valid_partial(curve, &pk);
+}
+
 static int atmel_ecdh_compute_shared_secret(struct kpp_request *req)
 {
 =09struct crypto_kpp *tfm =3D crypto_kpp_reqtfm(req);
@@ -182,6 +198,12 @@ static int atmel_ecdh_compute_shared_secret(struct kpp=
_request *req)
 =09=09return ret;
 =09}
=20
+=09ret =3D atmel_ecdh_validate_peer_pubkey(work_data->cmd.data);
+=09if (ret) {
+=09=09kfree(work_data);
+=09=09return ret;
+=09}
+
 =09atmel_i2c_enqueue(work_data, atmel_ecdh_done, req);
=20
 =09return -EINPROGRESS;
--=20
2.51.2

