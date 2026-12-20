Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729078;
	b=4XG8ccILW68Q4Thpop6S3w8KZn2u94m0R0woKJhDw4vVv7jHueSzkRlkelJ9lz1YosCL
	 ZBytBxSIhua70xICbpgr11ragpOwW6yZ5TcwlmoGC0qwxG+hmcyCasdBfdpacRKAhhD8/
	 Yt3Vdacyszz/zlPH5k45WPCDQOA33OTJX7kRXZxJlkDyh2NPDwoY7OV/HCN9WNveGOwhA
	 9+hrBz1Bi4XC9wAETlZ5zYuykllk0m/AgVBj7sGtXGFhyRnB/Ts8J81FiB5U9YdANdvN9
	 qby+uVhXwic2zxFW6RoakbVQtFs3lXzxGVbHUMTnYb0Y63a0d1RDB/JIm393n+SiPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1LU4IPLcnVzDe9orQpJ15BeWlbifqVX4hSvkZtq5I8s=;
	b=IyC+PH/lH+FGYZIyFELlVS4cv5prTzHLlkksRs05SINYOf9ileQ5RDhExa9aEdQosxN+
	 dNma5OFH9H3+1LV/+qWHsoCydj8GWJXYgCzAiCTqkXgNPBbeQNXOPYBJ8fHYu4I/ECLIO
	 D+KoNVzcATBO+VcVoFU72wqNBvJHKKhiOQz2Xy7ga7IU6FiMYD2ldbxVOsMKcUrOaJ/4g
	 EanWeD64xM5gLb2ND9n/b5Ssc5wsRr31mydhqQvKjzfNcZht/12vc3NWcJz2gmd6VB39S
	 nxyfHt4KPWzvbTNvpROvOK/HmMXbWO/1aeQqc8fHd/xyD0rftUCUS+Q3tIpIruR/ldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxncKrCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2E4C8606A334;
	Sun, 20 Dec 2026 01:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxncKrCS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 32D801F000DD;
	Sun, 20 Dec 2026 01:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729077;
	bh=1LU4IPLcnVzDe9orQpJ15BeWlbifqVX4hSvkZtq5I8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MxncKrCSYchdfML45siZbIjQg9AuAAcr9dwmxUuENtr3jEM4xa2LORrbcQ75XW4yI
	 3kC3xyIEYH+kf2M0ZWE0JKsvaIGnZULfqqQf+yzvbLVjtrtIBziTBWSEw5qjPzQO20
	 4eGFQZjDdNBxHuhEMmwthImAnMvOuFFO65beDHjhS14rdWmbpcMta0og+kbQZADP85
	 fw/MACylS0LNWsGlNLbdILp56bK19ptnypNR572bhHY/U/mPW8oIXsBZIuU4GuVPSh
	 8jlbDkGUKzmxL/IaRrkpjNgZz/l3ncfqv1fCFvXH9StY6Ly1ONC9B03IlUfEMzVIK3
	 t5ZMmGAjLksHQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH 08/25] tpm: tpm_tis: Defer the relinquish settling period
Date: Sun, 20 Dec 2026 03:10:19 +0200
Message-ID: <20261220011037.1461168-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Record the relinquish time and settle only when requesting a locality
again. This removes the unnecessary wait latency from the process.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_tis_core.c | 10 +++++++++-
 drivers/char/tpm/tpm_tis_core.h |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 1eeee9327be3..e0abe352e8f1 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -167,7 +167,7 @@ static int __tpm_tis_relinquish_locality(struct tpm_tis_data *priv, int l)
 	tpm_tis_write8(priv, TPM_ACCESS(l), TPM_ACCESS_ACTIVE_LOCALITY);
 
 	if (test_bit(TPM_TIS_SETTLE_AFTER_RELINQUISH, &priv->flags))
-		tpm_msleep(TPM_TIMEOUT);
+		priv->relinquish_time = ktime_get();
 
 	return 0;
 }
@@ -191,6 +191,14 @@ static int __tpm_tis_request_locality(struct tpm_chip *chip, int l)
 	unsigned long stop, timeout;
 	long rc;
 
+	if (priv->relinquish_time) {
+		s64 remaining = TPM_TIMEOUT * USEC_PER_MSEC;
+
+		remaining -= ktime_us_delta(ktime_get(), priv->relinquish_time);
+		if (remaining > TPM_TIMEOUT_RANGE_US)
+			usleep_range(remaining - TPM_TIMEOUT_RANGE_US, remaining);
+	}
+
 	if (check_locality(chip, l))
 		return l;
 
diff --git a/drivers/char/tpm/tpm_tis_core.h b/drivers/char/tpm/tpm_tis_core.h
index 741130056876..8612f4d85bf1 100644
--- a/drivers/char/tpm/tpm_tis_core.h
+++ b/drivers/char/tpm/tpm_tis_core.h
@@ -35,6 +35,7 @@ struct tpm_tis_data {
 	struct tpm_chip *chip;
 	u32 did_vid;
 	struct mutex locality_count_mutex;
+	ktime_t relinquish_time;
 	unsigned int locality_count;
 	int locality;
 	int irq;
-- 
2.47.3

