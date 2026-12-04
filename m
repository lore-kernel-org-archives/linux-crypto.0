Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380282;
	b=yfhFCQ34Epj5hrknY83Y4r5CtG2fN2NARuv4VUAOMYIW6vBUso9DzUUBPJGiI4wqNoRC
	 uMR6pGRWOaQsErtjUm+xSeDlOMb9TjKlhb2gM6OMf8kYasZ/J58vtwyJq/sAIz1xNuu7s
	 NwjFGjvXWtI/1kNHeM6AiK8KqteSn+wNh+0EM26qagcJWwKEy1Pb4DKHraRwuC+Ohw4qV
	 uPvOzKwWHgX1AQzsUmxO1UWcXopmMO24aqirKw233ezBlItd8vM2uNwTr5g3PmYy0r89a
	 UPTFlFScPP9cdTvNjt9RE3/0ui2nhvm/eMYo90oZMN/pmT2bbdOBXmk2M3EkjD8ROpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KN0VRRK9DalwYaPysSUjBNQVZno+UiLgTG1lUEBT7gk=;
	b=BTMjVmngSzDdIJeZbBmjJi4kygVlUNPdpd1akkY16m47kk29GsncLc47qYLZQRxvUUKX
	 sqIyUyeNgDXSnh5beluWXI8E29D9379tJuPSgK0ITeXd5T2qjSUl/vXZMr2LufBDjS+kV
	 d/+e9qgIaHh2SN/fq7rf141pqzKim0o4c4MN5I/E9gPKCdCaMPvhIN2EM6St/9sPlV9GU
	 xK0jEvXOsvgkVZYxTMTx5nFO88LfCju7uZA9BXx59k+Z9CwAja0ZMVh4rK02jE7zVAKnS
	 9HkHqwMqKtJgFCW24sgGXfWQadlypny38p/SNYviyrjd7xyVE4wmua0o9g8dWGhymDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=VKxW1ODb;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1C9606A32F
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 10:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1C9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=VKxW1ODb
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so838035c88.1
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 02:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380280; x=1796985080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KN0VRRK9DalwYaPysSUjBNQVZno+UiLgTG1lUEBT7gk=;
        b=VKxW1ODbDwv4l/Cf/goHN1nKj0QY+7cIoLKDRXWmVv3QFohV0gv/qZ3R94X3ocqai/
         ulf1biWqIsW76wyGIs/kbCN7ZbHQ9SZB9b4UtXGs5fVYpFA+0VCM8zPOb+0huj1kQ5hP
         UKtkqKPAdQ1eIxoCvchRxkoidNgox3jtLEqq4pqk8paweTlUNRUZWXrrUzni1Z0ckx2U
         MzSJzszZPwpJBKaNKEWER4iI8tZufmDMGb5Jg3J9m358ub6qMWUi+wJzPw/gzBiCyxGl
         TThdsUALyvqHRjgUTafR1Ag2eRDMjQ9XvTEPPGvOoluQbn4JCmRUVQ0I8gDKdsjGsBC4
         uI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380280; x=1796985080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KN0VRRK9DalwYaPysSUjBNQVZno+UiLgTG1lUEBT7gk=;
        b=d3QNh9/RuBJVo0jC8kAnsGQYG3WIjWnh/a+8IyYeR+BD7dhKyWKrHggWfv33hX/YRv
         +v5n9y0daZc0Um1xHtQndIC4h52INlFihMNffOr1yG8JvJ72JsllH0zrOZredxBc6ViL
         W5WinC+sy+N8qkp2uP5sq62maPY/t9DVGAwOQtLneC6zdUGebiYohfBrr2Bp2XHRVoLb
         QmDPHrCgkaUSTYwJC1O7ueFUWfnYCqJwyxFUt7epW0bJjWwDyJyBZiEOUcw4//rNNPND
         0X1KWTzRkbIPGzHi6bqD7xbjSTOrL2ztZ0DVhc4teVyE9Z/gC6QHI5beZ5YosMS3cDjr
         1W5Q==
X-Forwarded-Encrypted: i=1; AL+hErE3IyFXyDXxL/FRtEGZPMsSjeKYvXXkAjhgvCC8BQtN+JAUzm8PKdM4JRw/D4wzzEydfvnPo8bYWh1XU0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z//tuvOE1klNPbPemZEU9wmwIY65Eucp7mBPvsbnx5BifaV5/VP
	//YoHK18Osp66rtc1GQLnZNWHykGg/p9BUK8nos5dx9PnOJDIXYiUkb9f9hgk74wcw==
X-Gm-Gg: AZFdTZeS+xw3JxNKoIrxBQ5XeNEEfDsqcrkA5rf+D7jTOh25WkYlvbnneFNy6IqGDis
	VbGcGuf/74L9hnot6Oz2TiY8vMNnSj7+lMGV3NYZnjnv+2gss8+prx3jZDTlm+SNsJoyP3TmC4v
	yMpsdEFv2VmJHiB260yDAsP9yZ5CPll4AQRHB615GzDj9HkI4TMFN9zYC42YDg+BECO89BN5U7D
	l0/iT7hSToIeAO0QulGbD2ykyaNwzanHuRCHR2v3nqeZf220PEp2R24AnEseRhyHHToZ62Y3ZDT
	ZU8IuHueO5jVSpLrFidwsB6PxS1USYoFUqQTKfFbHSaRghD7sVjlXcRH4oEWrMoTL5K+74EbA9A
	yRDuX9Cus+n1HKbEFuiEV9DFdzrwDw9Hr+P2/yHwF4Xie0lTyxQqEopBEIeKOTS3/tpMMAYUd8l
	kJnXSAiKvI/wof9F5qCMzCPMw/V1lEQAEIRVdAtjy+1cBfbwmchi93oggE5lAX9+KTC2uWuAhOl
	ExvxSY9hCZ6yiAoO2Pb9KuACqw61cpKW14DmPcgIgokQb3DLlXm/xDUTaqVMvEhMjGOCUoYs6sC
	YPokcu90Oa/UJRTh1sW3YBVlwkEHMwhWDVH2KwW4
X-Received: by 2002:a05:693c:65d9:b0:387:4455:b38b with SMTP id 5a478bee46e88-38752194207mr1443014eec.24.1796380280341;
        Fri, 04 Dec 2026 02:31:20 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:20 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:46 +0530
Subject: [PATCH v6 1/9] greybus: operation: keep request active across
 message_send
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gb-uart-transport-v6-1-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7213; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=opY7LrdvGiVDayifQtXgBozEr6oZIaPDGgoZ4pTDnMA=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZhSw3CNZJ8QBA2HVq5iZsevd1YeA7ak/ShR
 hXK3VoU8z+JAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dNnYD/49erpwro1qw4moZn0UyfYelIkFA+9y6zF3rc7Vc/94PVSx/WV+EehVfcDL0tn6leOpHxb
 9GpWKzKwszu2T17QtWvUnq42By1y4Q+uKVMnDMOzdl6W6I4uGuTO9k1GiVhZJMZ7eok1GE9VvoA
 RbTKt8g/6veAQ3DAUvVVO8U6pfdNv2lsHl4mtc4kUUK2I0uSPtG7cmWKzzDIudh7WiCL6l1+nCS
 ky24EaXStJ6cYjjKB+zuIoPijVoh09S/ylb6Ah2793WKViB392VuyIS6KqfxuHd4GFt2si5cvem
 n9x7oTto9W81+Buy33ObeTtZYzxckxIrlR6+o6YM3ewgZM7wShNXsUccPndSZ8zq2do1OouieeD
 64jJ0SGFt4EaxLiJ3ZLfHNsugBxkqxmYPNTt0yPqtvUGnuOLE5rJMfFR7/l+b9gaS2vYnL13UZx
 NrW1+nBzmUQxFJFoK+XVbXQso1NB1IN/0NFmGDw6PwJtoPfSZjO//bzlvF990zPzHQovYxFarVI
 2MjH9TfVQpsDm5agVLkDh8Ii9Y7um2HySfwcR7Lhv4NSJ0PIIhQ3VmUCPQau9fcdylqv7Unl6cP
 YmAeqXzi64l6LSgt5av2rOBMeMo0iAHUguwPX4NRfkxKxtHdg3IrHQ8IJr/eAso4kYZzRbvde0F
 rsMHhRDD2Y6/xLg==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

gb_operation_request_send() takes a single active count, and completion
drops it. This would be fine normally, but in case of cancellation (in
gb_softsvc context, this would happen in module_removed), completion
(gb_operation_work), can drop the active count, while message_send is
running.
The core does call message_cancel before dropping the active count,
but in most normal circumstances, cancelling an operation that is
already writing over a protocol (UART) is not really possible. So we
are only left with making the core wait for the said write to complete
instead of making active count 0 while message_send is in progress.
The patch takes a second reference and active count before the send
and drop them once it returns. If the connection starts tearing down
between the two calls, return 0 and let the cancel complete the
operation.
Since it took at least me a while to truely understand what the initial
sashiko-bot report meant, here is an example:
       Thread A                     Thread B + worker                  active
       ------------------------     ------------------------------     ------
  1    get_active()                                                      1
  2    gb_message_send()
  3      GbNode::write() ...
  4      ... blocked                state = DISCONNECTING
  5      ... blocked                gb_operation_cancel()
  6      ... blocked                  result_set(-ESHUTDOWN)
  7      ... blocked                  queue_work(completion)
  8      ... blocked                  wait_event(!active)  [sleeps]
  9      ... blocked                [worker] gb_operation_work()
 10      ... blocked                [worker]   put_active()   [:292]     0
 11      ... blocked                  wait_event wakes, returns       <- too early
 12      ... blocked                gb_module_del() returns
 13      ... blocked                [softsvc] Module::drop finishes
 14      ... blocked                serdev port closed, unbind done   <- bad
 15      write() returns
 16    return to caller

This patch simply takes an extra active count when calling
gb_message_send. in core. It also treats both requests and response
the same, i.e. clear an active count when gb_message_sent() is
called. Earlier, this was only being done for responses.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/operation.c | 61 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/drivers/greybus/operation.c b/drivers/greybus/operation.c
index 7e12ffb2dd60..a9eada39ec79 100644
--- a/drivers/greybus/operation.c
+++ b/drivers/greybus/operation.c
@@ -37,42 +37,55 @@ static int gb_operation_response_send(struct gb_operation *operation,
  * Increment operation active count and add to connection list unless the
  * connection is going away.
  *
- * Caller holds operation reference.
+ * Caller holds operation reference and connection->lock
  */
-static int gb_operation_get_active(struct gb_operation *operation)
+static int __gb_operation_get_active(struct gb_operation *operation, int count)
+	__must_hold(&operation->connection->lock)
 {
 	struct gb_connection *connection = operation->connection;
-	unsigned long flags;
 
-	spin_lock_irqsave(&connection->lock, flags);
 	switch (connection->state) {
 	case GB_CONNECTION_STATE_ENABLED:
 		break;
 	case GB_CONNECTION_STATE_ENABLED_TX:
 		if (gb_operation_is_incoming(operation))
-			goto err_unlock;
+			return -ENOTCONN;
 		break;
 	case GB_CONNECTION_STATE_DISCONNECTING:
 		if (!gb_operation_is_core(operation))
-			goto err_unlock;
+			return -ENOTCONN;
 		break;
 	default:
-		goto err_unlock;
+		return -ENOTCONN;
 	}
 
-	if (operation->active++ == 0)
+	if (operation->active == 0)
 		list_add_tail(&operation->links, &connection->operations);
 
-	trace_gb_operation_get_active(operation);
+	operation->active += count;
 
-	spin_unlock_irqrestore(&connection->lock, flags);
+	trace_gb_operation_get_active(operation);
 
 	return 0;
+}
+
+/*
+ * Increment operation active count and add to connection list unless the
+ * connection is going away.
+ *
+ * Caller holds operation reference.
+ */
+static int gb_operation_get_active(struct gb_operation *operation)
+{
+	struct gb_connection *connection = operation->connection;
+	unsigned long flags;
+	int ret;
 
-err_unlock:
+	spin_lock_irqsave(&connection->lock, flags);
+	ret = __gb_operation_get_active(operation, 1);
 	spin_unlock_irqrestore(&connection->lock, flags);
 
-	return -ENOTCONN;
+	return ret;
 }
 
 /* Caller holds operation reference. */
@@ -726,6 +739,7 @@ int gb_operation_request_send(struct gb_operation *operation,
 	struct gb_connection *connection = operation->connection;
 	struct gb_operation_msg_hdr *header;
 	unsigned int cycle;
+	unsigned long flags;
 	int ret;
 
 	if (gb_connection_is_offloaded(connection))
@@ -758,11 +772,17 @@ int gb_operation_request_send(struct gb_operation *operation,
 	gb_operation_result_set(operation, -EINPROGRESS);
 
 	/*
-	 * Get an extra reference on the operation. It'll be dropped when the
-	 * operation completes.
+	 * Take two references and active counts. One is dropped when the
+	 * operation completes, the other when the host driver is done with the
+	 * request, so that cancelling the operation waits for both. Take both
+	 * counts under one lock, so the operation can't be cancelled in between.
 	 */
 	gb_operation_get(operation);
-	ret = gb_operation_get_active(operation);
+	gb_operation_get(operation);
+
+	spin_lock_irqsave(&connection->lock, flags);
+	ret = __gb_operation_get_active(operation, 2);
+	spin_unlock_irqrestore(&connection->lock, flags);
 	if (ret)
 		goto err_put;
 
@@ -779,8 +799,10 @@ int gb_operation_request_send(struct gb_operation *operation,
 
 err_put_active:
 	gb_operation_put_active(operation);
+	gb_operation_put_active(operation);
 err_put:
 	gb_operation_put(operation);
+	gb_operation_put(operation);
 
 	return ret;
 }
@@ -880,6 +902,9 @@ void greybus_message_sent(struct gb_host_device *hd,
 	 * reference to the operation.  If an error occurred, report
 	 * it.
 	 *
+	 * The host driver is done with the message, so drop the reference and
+	 * active count taken when it was sent. If a response failed, report it.
+	 *
 	 * For requests, if there's no error and the operation in not
 	 * unidirectional, there's nothing more to do until the response
 	 * arrives. If an error occurred attempting to send it, or if the
@@ -892,15 +917,15 @@ void greybus_message_sent(struct gb_host_device *hd,
 				"%s: error sending response 0x%02x: %d\n",
 				connection->name, operation->type, status);
 		}
-
-		gb_operation_put_active(operation);
-		gb_operation_put(operation);
 	} else if (status || gb_operation_is_unidirectional(operation)) {
 		if (gb_operation_result_set(operation, status)) {
 			queue_work(gb_operation_completion_wq,
 				   &operation->work);
 		}
 	}
+
+	gb_operation_put_active(operation);
+	gb_operation_put(operation);
 }
 EXPORT_SYMBOL_GPL(greybus_message_sent);
 

-- 
2.56.1

