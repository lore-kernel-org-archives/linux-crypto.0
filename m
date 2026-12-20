Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734316;
	b=aa55e4iV27etH9PsLg/tCaaDUrm05++nRscVHtkFeeRMI9Rb9Kman94kFg6qxF3m7hiP
	 IXvqVsmFOowLQsFUn+ER5oGiQOg1++Pug9qiGrbYDqJXhdgL8NpG5cUiqMPZvctz6HMkE
	 6lNm96aM68SGMSUq9QMFenFgYj5MttNJxXCYsi5ofNZLfe3SKoO36tNsakuNm8nmqVdXN
	 e45r42lF1PwuqlOitRKAizzEyL0WuFnjvVX3YQYNgTLEMzQlchLoxxAG/oiYk+5+ga4xV
	 L0T2LRS7HUFyaufufx/5CjFb2+mU5tuZjnCRqb8m6Mnnxs4y0rfGZkegZWa7fd4VZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1LU4IPLcnVzDe9orQpJ15BeWlbifqVX4hSvkZtq5I8s=;
	b=sjyVye6aUmy7LSoxnLDraYRKH+oWYz5kl6duVBOc6bMQLz4yRSwyTlken/xLFd0VhiPP
	 u7fZVHvdEXi7o7FuzKbdyyU7SRKLIQvXrS32A7AMhCmnqhZxhVGDQ/yg5ZBOjDwL+p341
	 Fgi2rpj1sn2rT1yoDmWSqqz7sQyruIfO2qQwQZvrzsEicKKt+eTsI1UuxTcQnVJg5eDW9
	 k2b4teNaOb0dltzz1ecttpzaa3zngl9OSMTtm3x5IfuUe8+p7r95qYWt+JB98tNAwatp/
	 W0uGzN/ja1Ch2Pm3bK905fFpdf3R5lJq4NXSgH90J7PfJ4ryDmNLr2f+octC8Sgp2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUf1yYuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 27C5F606A33A;
	Sun, 20 Dec 2026 02:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUf1yYuR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 370311F000D9;
	Sun, 20 Dec 2026 02:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734315;
	bh=1LU4IPLcnVzDe9orQpJ15BeWlbifqVX4hSvkZtq5I8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DUf1yYuRcMMm9yLjMzSlGVZkBxakkzG8VX03fevVNxw0fYudaE0zAq57SkSH/JPKv
	 496+NMxEDVL+iladYgzrtWKYPqi9m3bYL64g6D4XJ0JstnAT/KcaC+P+4s54/zVJ22
	 TKWebAc0RneBZu6li5OmJoqwDxHFcW34GdR3PsLSyc/2F4o9TcYVJI/EQ4gVGwU1Dp
	 v5GxzHt4POLsIKM+J3iFrFMYkF8uwZo1IbZB+63Neya9lhylUe3v5lWGMhit8pGZkC
	 ZURUZchRkizMV9/LwX6X62AjiyNWgrvtu/8fT5mUW5BW8DPb5LI4dn7SabXvX0kpPA
	 nbsYNKPw2C3Lg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Subject: [PATCH v2 08/25] tpm: tpm_tis: Defer the relinquish settling period
Date: Sun, 20 Dec 2026 04:37:31 +0200
Message-ID: <20261220023749.2382873-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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

